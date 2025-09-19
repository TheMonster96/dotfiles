vim.keymap.set({'n', 'v'}, '<C-s>', "<cmd>w<cr><esc>")

vim.keymap.set({'n', 'v'}, '<C-j>', function() print(vim.inspect(vim.api.nvim_win_get_cursor(0))) end)

vim.keymap.set({'n', 'v'}, 'y', [["+y]])

vim.keymap.set({'n', 'v'}, 'p', [["+P"]])

vim.keymap.set('n', '<C-x>', '"+ylx', {noremap=true})
vim.keymap.set('v', '<C-x>', '"+ygvx', {noremap=true})


vim.keymap.set({'n', 'v'}, '<Left>', function()
		if vim.api.nvim_win_get_cursor(0)[2] == 0 then
			return "k$"
		else
			return "<Left>"
		end

	end, 
{expr=true, noremap=true})

vim.keymap.set({'n', 'v'}, 'h', function ()
		if vim.api.nvim_win_get_cursor(0)[2] == 0 then
			return "k$"
		else	
			return "h"
		end
	end,
{expr=true, noremap=true})


--[[vim.api.nvim_create_autocmd({'BufEnter'}, {
	callback= function(event) 
		print(string.format("event fired %s", vim.inspect(event)))	
	end
	} 
)--]]


vim.keymap.set('n', '<S-m>', function() 
	
	vim.cmd("messages clear ")
	
	end
)

-- Files and Directory scan for File Explorer Implementation

--[[vim.keymap.set('n', '<C-d>', function()
	
	--local file=assert(io.open('text.txt', 'r'), "File not opened")
	local files={}
	local index=1

	for name, type in vim.fs.dir("C:/Users/franc/.") do 
		print(string.format("%s is a %s, index is %s", name, type, index))
		table.insert(files, {name, type})
		print(vim.inspect(files[index]))
		index = index + 1
	end
	
	--file:close()
end)

--]]

--[[
-- Keymap to clear all unused buffers (not in current scope)
--	
--]]--


vim.keymap.set('n', '<S-c>', function() 
		
		local handle=vim.api.nvim_list_bufs()
		local current_win=vim.api.nvim_get_current_win()
		local current_buf=vim.api.nvim_get_current_buf()

		print(vim.inspect(handle), current_win, current_buf)
		
		for i, buf in pairs(handle) do
			print("Current buffers: " .. vim.inspect(handle) .. " Current handle buffer: " .. buf .. " Current buffer: " .. current_buf)
			if buf == current_buf then 
				vim.cmd('bw! ' .. buf)			
			end
		end

			
	end
)

vim.keymap.set('n', '<S-s>', '<cmd>so<cr><esc>')

vim.keymap.set('n', '<S-t>', '<C-w><C-w>')

vim.keymap.set('n', '<S-q>', function()
		vim.cmd("q")
	end
)

--[[
-- Keymap to switch current buffer but keeping the same window
--
--]]--

vim.keymap.set('n', '<Tab>', function()
		local bufs_num=vim.api.nvim_list_bufs()
		local current_buf=vim.api.nvim_get_current_buf()
		local next_buf=nil
		local index=nil

		if #bufs_num > 1 then
			
			for i=1, #bufs_num do
				if current_buf == bufs_num[i] then
					index=i
					print("Current buffer index: ", index)
					break
				end
			end


			print(index)

			if (index + 1) <= #bufs_num then
				print("Next Buffer: ", index+1)
				vim.api.nvim_win_set_buf(0, bufs_num[index+1])
			else
				print("Next Buffer: 1")
				vim.api.nvim_win_set_buf(0, bufs_num[1])
			end

		end
		
	end
)

--[[
-- Same but backwards
--]]--

vim.keymap.set('n', '<<Tab>', function()
		local bufs_num=vim.api.nvim_list_bufs()
		local current_buf=vim.api.nvim_get_current_buf()
		local next_buf=nil
		local index=nil

		if #bufs_num > 1 then
			
			for i=1, #bufs_num do
				if current_buf == bufs_num[i] then
					index=i
					print("Current buffer index: ", index)
					break
				end
			end


			print(index)

			if (index - 1) > 0 then
				print("Next backwards buffer: ", index-1)
				vim.api.nvim_win_set_buf(0, bufs_num[index-1])
			else
				print("Next backwards Buffer: ", #bufs_num)
				vim.api.nvim_win_set_buf(0, bufs_num[#bufs_num])
			end

		end
		
end
)

--[[
-- Keymap to close the current buffer (useful to close help after visiting the manual)
--]]--


vim.keymap.set('n', '<A-b>', function() 
	
		vim.api.nvim_buf_delete(0, {force=false}) 
	end
)




vim.keymap.set('n', '<S-b>', function() end)

vim.keymap.set('n', '<C-n>', function()
		
		local handle=vim.api.nvim_list_bufs()
		local current_win=vim.api.nvim_get_current_win()
		local current_buf=vim.api.nvim_get_current_buf()

		print(vim.inspect(handle), current_win, current_buf)
		
		for buf in pairs(handle) do 
			if buf == current_buf then 
				print("This is the current buffer for the window you're looking at: " .. buf)
			end
			print(buf)	
		end
	end
)
