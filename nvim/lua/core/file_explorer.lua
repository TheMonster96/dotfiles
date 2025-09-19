vim.opt.termguicolors=true
local path= "Z:/Desktop"
--vim.o.leader=' '



function initializeKeymaps()
	vim.keymap.set('n', '<Space>e', function() 
			createBuf("Explorer")
		end
	)

	vim.keymap.set('n', '<Space>r', function() 
			destroyBuf()
		end
	)

	vim.keymap.set('n', '<Space>u', function()
			checkExistingBuffer()
		end
	)

	vim.keymap.set('n', '<Space>t', function () 
			listBufferNames()
		end
	)
end

local file_explorer={ 
	files={},
	buf=nil,
	start_buf=vim.api.nvim_get_current_buf(),
	keymaps=initializeKeymaps()
}

function listBufferNames()
	local bufs=vim.api.nvim_list_bufs()
	local buf_names={}

	for buf in pairs(bufs) do
		if vim.api.nvim_buf_is_valid(buf) then 
			table.insert(buf_names, vim.api.nvim_buf_get_name(buf))
		end
	end

	print(vim.inspect(buf_names))
end

function checkExistingBuffer()
	local bufs=vim.api.nvim_list_bufs()

	for buf in pairs(bufs) do
		if vim.api.nvim_buf_is_valid(buf) and vim.api.nvim_buf_get_name(buf):sub(-8) == "Explorer" then
			print(buf)
			return {buf, true}
		end
	end

	return {false, false}
	
end


function destroyBuf()
	print(file_explorer.buf)
	local results=checkExistingBuffer()
	print(vim.inspect(results))
	if file_explorer.buf ~= nil or results[2] then
		vim.api.nvim_buf_delete(results[1], {force=true})
		vim.api.nvim_win_set_buf(0, file_explorer.start_buf)
		file_explorer.buf=nil
	else
		print("There is no exlporer currently created")
	end

end

function createBuf(name)
	print(vim.inspect(checkExistingBuffer()))	
	if not checkExistingBuffer()[2] then  
		local buf = vim.api.nvim_create_buf(listed, false)
				
		

		print(buf)
		assert(buf, "Buffer not created")
		file_explorer.buf=buf
		
		vim.api.nvim_set_option_value("buftype", "nofile", {buf=file_explorer.buf})
		vim.api.nvim_set_option_value("filetype", "explorer", {buf=file_explorer.buf})
		vim.api.nvim_set_option_value("modifiable", true, {buf=file_explorer.buf})

		if pcall(function() vim.api.nvim_buf_set_name(file_explorer.buf, "Explorer") end) then
			print("Successfully set name")
		else
			print("Something went wrong in setting name")
		end

		readDir(path)
		print(vim.inspect(file_explorer.files))
		initializeBuf()
		vim.api.nvim_buf_set_keymap(file_explorer.buf, 'n', '<CR>', string.format(':lua color_item()<CR>'), {})

		vim.api.nvim_win_set_buf(0, file_explorer.buf)

	else 
		print("Buffer already exists")
	end
end

function readDir(path)

	for name, type in vim.fs.dir(path) do 
		--print(string.format("%s is a %s, index is %s", name, type, index))
		
		if type == 'directory' then
			table.insert(file_explorer.files, name .. "/"  )
		elseif type == 'file' and name:sub(-4) == '.lnk' then
			table.insert(file_explorer.files, name .. "@")
		else
			table.insert(file_explorer.files, name)
		end

		--print(vim.inspect(files[index]))
		--index = index + 1
	end
end
--@field files table
function initializeBuf()
	vim.api.nvim_buf_set_lines(file_explorer.buf, 0, -1, false, file_explorer.files)
end
vim.cmd("messages clear")

--print(vim.inspect(files))



local ns_id=vim.api.nvim_create_namespace("ExplorerNS")
--vim.api.nvim_set_hl(0, "ExplorerDirectory", {fg="#FF00FF", bold=true, force=true})
--vim.api.nvim_set_hl(0, "ExplorerLink", {fg="#0000FF", bold=true, force=true})




function color_item()
	local line= vim.api.nvim_get_current_line()
	local line_num=vim.api.nvim_win_get_cursor(0) 
	local last_line_character=line:sub(-1)

	print(last_line_character)

	if last_line_character == "/" then
		
		local hl=vim.api.nvim_buf_add_highlight(file_explorer.buf, 0, "ExplorerDirectory", line_num[1]-1, 0, -1)
	
	elseif last_line_character == "@" then
	
		hl=vim.api.nvim_buf_add_highlight(file_explorer.buf, 0, "ExplorerLink", line_num[1]-1, 0, -1)
	end
end



