local Conny = {}
Conny.Tablify = {}
Conny.Tablify["NORMAL"] = function(Data, Delimiter)
	local Len = Data:len()
	local ParsingString, ResultingTable = "", {}
	for Index = 1, Len, 1 do
		local Sub = Data:sub(Index, Index)
		if Index == Len then
			ParsingString = ParsingString .. Sub
			ResultingTable[#ResultingTable+1] = ParsingString
			ParsingString = nil
		elseif Sub == Delimiter
			ResultingTable[#ResultingTable+1] = ParsingString
			ParsingString = ""
		else
			ParsingString = ParsingString .. Sub
		end
	end
	return ResultingTable
end
Conny.Tablify.Execute = function(Type, Data, Delimiter)
	if Conny.Tablify[Type] then
		return Conny.Tablify[Type](Data, Delimiter)
	end
end
function Conny.JsonToTable(FileName) -- FileName is provided as the path and full name of the file in one I.E. c:/path/to/file.json or /folder/folder/file.json
	local File, Error = io.open(FileName)
	if not File then
		io.write("[CONNY]: ", Error, "\n")
		return
	end
	local Data = File:read("*all")
	Data = Conny.Tablify.Execute("NORMAL", Data, "\n")
	
end

return Conny