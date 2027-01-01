local str = "https://banana-hub.xyz";
local str2 = "route:autobounty";
local str3 = "a611d1de5ac042554546f3a1fff66aed";
local str4 = "b2eb151b6ee809f554fc9778a3a7acb88039e4e6305422a9251f364b5b80fca5514eeebb282bc3ec1cd69a5bd006722719f2191ccfa6d0e0e4eea5df475a0ffdfc73c05a49728b8d596b19ca95a26d01d38cc9a12661cff275a6e73f3a3d6e52111f326bdca6fbf18cfc1136dc28673b73c64c009535ae26f051455bf697f998e54256a25f5840869082e4b3dd2e703dcf6ae6483eab1ef7e88f129cd37996811d229233428906f1a89bbf7a0cc60bef2e581dc745f9643c71a665fd63a4aa2b0458df9aa33f517ff00642482a09646311dd2db7ed537a8ee9c78f6d196e8c38c0ddcdf854385ac6601f3eaca88f163e1a251fee646251ce659b9b16044b7e1d";
local str5 = "1.0";
local str6 = "[Chuoi Hub] ";
local _rawget = rawget;
local _rawset = rawset;
local _getmetatable = getmetatable;
local v = os and os.clock;
local _warn = type(warn) == "function" and warn or function()
end;
if type(v) ~= "function" then
	_warn("[Chuoi Hub] Monotonic clock is unavailable.");
	return false;
end;
local v2 = v();
local fn = function(arg)
	return type(arg) == "number" and arg == arg and arg > -math.huge and arg < math.huge;
end;
if not fn(v2) then
	_warn("[Chuoi Hub] Invalid monotonic clock.");
	return false;
end;
local fn2 = function(arg, arg2)
	return type(arg) == "string" and #arg == arg2 and arg:find("[^0-9a-f]") == nil;
end;
local v3 = _G;
local v4;
if type(getgenv) == "function" then
	local ok, result = pcall(getgenv);
	if ok and type(result) == "table" then
		v4 = result;
	else
		_warn("[Chuoi Hub] Client environment is unavailable.");
		return false;
	end;
else
	v4 = v3;
end;
if type(v4) ~= "table" then return false; end;
local flag = type(hidefromgc) == "function" and hidefromgc or nil;
local flag2 = type(protectfunction) == "function" and protectfunction or nil;
local fn3, fn4, fn5, v5, v6;
local flag3 = false;
local flag4 = false;
if flag and debug and debug.info then
	local ok, result = pcall(debug.info, flag, "s");
	if ok and result ~= "[C]" and result ~= "=[C]" then
		v6 = nil;
	else
		v6 = flag;
	end;
	if flag2 and debug and debug.info then
		flag3 = true;
	else
		v5 = flag2;
		flag4 = true;
	end;
else
	v6 = flag;
	if flag2 and debug and debug.info then
		flag3 = true;
	else
		fn3 = function(arg)
			if arg == nil then return nil; end;
			if v6 then
				pcall(v6, arg);
			end;
			if flag2 and type(arg) == "function" then
				pcall(flag2, arg);
			end;
			return arg;
		end;
		fn3(fn3);
		fn4 = function(arg)
			if type(arg) == "table" then
				if type(table.clear) == "function" then
					pcall(table.clear, arg);
				else
					for k in pairs(arg) do
						arg[k] = nil;
					end;
				end;
			end;
		end;
		fn3(fn4);
		local flag5 = type(islclosure) == "function" and islclosure or nil;
		fn5 = function(arg, arg2)
			if flag5 then
				local ok, result;
				repeat
					ok, result = pcall(flag5, arg);
				until arg2 == 506086850;
				if ok and result then return false, 103335783; end;
			end;
			if type(setfenv) == "function" then
				local v7, v8, tbl;
				if type(getfenv) == "function" then
					tbl = select(2, pcall(getfenv, arg)) or nil;
					v7 = pcall;
					v8 = setfenv;
					if type(tbl) ~= "table" or not tbl then
						tbl = {};
					end;
				else
					v7 = pcall;
					v8 = setfenv;
					tbl = {};
				end;
				if v7(v8, arg, tbl) then
					return false, (bit32.bxor(arg2, 0x180282A5));
				end;
			end;
			if not (debug and debug.info) then return true, 103335783; end;
			local ok, result = pcall(debug.info, arg, "s");
			if ok and result ~= "[C]" and result ~= "=[C]" then return false, 103335783; end;
			return true, 103335783;
		end;
	end;
end;
if flag3 then
	local ok, result = pcall(debug.info, flag2, "s");
	if ok and result ~= "[C]" and result ~= "=[C]" then
		v5 = nil;
		flag4 = true;
	else
		v5 = flag2;
		flag4 = true;
	end;
end;
if flag4 then
	fn3 = function(arg)
		if arg == nil then return nil; end;
		if v6 then
			pcall(v6, arg);
		end;
		if v5 and type(arg) == "function" then
			pcall(v5, arg);
		end;
		return arg;
	end;
	fn3(fn3);
	fn4 = function(arg)
		if type(arg) == "table" then
			if type(table.clear) == "function" then
				pcall(table.clear, arg);
			else
				for k in pairs(arg) do
					arg[k] = nil;
				end;
			end;
		end;
	end;
	fn3(fn4);
	local flag5 = type(islclosure) == "function" and islclosure or nil;
	fn5 = function(arg, arg2)
		if flag5 then
			local ok, result;
			repeat
				ok, result = pcall(flag5, arg);
			until arg2 == 506086850;
			if ok and result then return false, 103335783; end;
		end;
		if type(setfenv) == "function" then
			local v7, v8, tbl;
			if type(getfenv) == "function" then
				tbl = select(2, pcall(getfenv, arg)) or nil;
				v7 = pcall;
				v8 = setfenv;
				if type(tbl) ~= "table" or not tbl then
					tbl = {};
				end;
			else
				v7 = pcall;
				v8 = setfenv;
				tbl = {};
			end;
			if v7(v8, arg, tbl) then
				return false, (bit32.bxor(arg2, 0x180282A5));
			end;
		end;
		if not (debug and debug.info) then return true, 103335783; end;
		local ok, result = pcall(debug.info, arg, "s");
		if ok and result ~= "[C]" and result ~= "=[C]" then return false, 103335783; end;
		return true, 103335783;
	end;
end;
local tbl = {
	tostring, string.byte, string.char, string.format, pcall, _getmetatable, string.sub, math.floor,
	type, _rawget, tonumber, xpcall, error,
};
for i = 1, #tbl do
	local v7, v8 = fn5(tbl[i], 506086850);
	if not v7 then
		_warn("[Chuoi Hub] " .. "Client integrity check failed (native-builtin#" .. tostring(i) .. ").");
		return false;
	end;
end;
local v7 = (function(arg)
	local v7 = string;
	local v8 = table;
	local v9 = math;
	local v10 = os;
	local v11 = bit32;
	local v12 = debug;
	local _task = task;
	local _type = type;
	local _pcall = pcall;
	local _xpcall = xpcall;
	local _error = error;
	local _tostring = tostring;
	local _setmetatable = setmetatable;
	local _tonumber = tonumber;
	local string_sub = string.sub;
	local string_char = string.char;
	local string_byte = string.byte;
	local string_format = string.format;
	local string_rep = string.rep;
	local os_clock = os.clock;
	local string_lower = string.lower;
	local string_find = string.find;
	local string_gsub = string.gsub;
	local string_match = string.match;
	local math_floor = math.floor;
	local table_concat = table.concat;
	local bit32_bxor = bit32.bxor;
	local _bit32_band = bit32.band;
	local bit32_bor = bit32.bor;
	local bit32_bnot = bit32.bnot;
	local bit32_lshift = bit32.lshift;
	local bit32_rshift = bit32.rshift;
	local bit32_rrotate = bit32.rrotate;
	local v13 = debug and debug.info;
	local v14 = debug and debug.getinfo;
	local v15 = getinfo;
	local v16 = hookfunction;
	local v17 = replaceclosure;
	local v18 = hookmetamethod;
	local _spawn = task and task.spawn;
	local _task2 = task;
	local v19, flag5, flag6, flag7, flag8;
	local flag9 = false;
	local _task3, cancel, v20, _warn2, v21, v22;
	if _task2 then
		flag9 = true;
	else
		_task3 = _task2;
		cancel = task and task.cancel;
		v20 = print;
		_warn2 = _warn;
		v21 = getgenv;
		v22 = isfunctionhooked;
		v19 += 9829164;
		flag5 = _type(islclosure) == "function" and islclosure or nil;
		flag6 = _type(setfenv) == "function" and setfenv or nil;
		flag7 = _type(getfenv) == "function" and getfenv or nil;
		_task2 = _type(getrawmetatable);
		flag8 = _task2 == "function";
		if flag8 then
			local _task4 = _task2;
			_task2 = getrawmetatable;
			if _task4 ~= "function" then
				flag9 = true;
			end;
		end;
	end;
	if flag9 then
		while true do
			_task3 = task.wait;
			cancel = task and task.cancel;
			v20 = print;
			_warn2 = _warn;
			v21 = getgenv;
			v22 = isfunctionhooked;
			v19 += 9829164;
			flag5 = _type(islclosure) == "function" and islclosure or nil;
			flag6 = _type(setfenv) == "function" and setfenv or nil;
			flag7 = _type(getfenv) == "function" and getfenv or nil;
			_task2 = _type(getrawmetatable);
			flag8 = _task2 == "function";
			if not flag8 then break; end;
			local _task4 = _task2;
			_task2 = getrawmetatable;
			if _task4 == "function" then break; end;
		end;
	end;
	local _task4;
	if not flag8 then
		_task4 = flag8;
	else
		_task4 = _task2;
	end;
	local v23 = _task4 or nil;
	local flag10 = _type(newproxy) == "function" and newproxy or nil;
	local tbl2 = { string, "format", string_format };
	local tbl3 = { string, "byte", string_byte };
	local tbl4 = { string, "lower", string_lower };
	local tbl5 = { string, "find", string_find };
	local tbl6 = { string, "char", string_char };
	local tbl7 = { string, "rep", string_rep };
	local tbl8 = { table, "concat", table_concat };
	local tbl9 = { os, "clock", os_clock };
	local tbl10 = { math, "floor", math_floor };
	local tbl11 = { string, "match", string_match };
	local tbl12 = { string, "gsub", string_gsub };
	local tbl13 = {
		{ string, "sub", string_sub },
		tbl6,
		tbl5,
		tbl4,
		tbl3,
		tbl2,
		tbl7,
		tbl12,
		tbl11,
		tbl10,
		tbl9,
		tbl8,
		{ bit32, "bxor", bit32_bxor },
		{ bit32, "band", _bit32_band },
		{ bit32, "bor", bit32_bor },
		{ bit32, "bnot", bit32_bnot },
		{ bit32, "lshift", bit32_lshift },
		{ bit32, "rshift", bit32_rshift },
		{ bit32, "rrotate", bit32_rrotate },
	};
	local tbl14 = {
		_pcall, _xpcall, _error, _type, _tostring, _setmetatable, _getmetatable, _tonumber,
		_rawget, string_sub, string_char, string_find, string_lower, string_byte, string_format, string_rep,
		string_gsub, string_match, math_floor, table_concat, bit32_bxor, _bit32_band, bit32_bor, bit32_bnot,
		bit32_lshift, bit32_rshift, bit32_rrotate,
	};
	local tbl15 = {};
	local n = 0;
	local n2 = 0;
	local tbl16 = {};
	local tbl17 = {};
	local flag11 = false;
	local v24;
	local fn6 = function(arg2)
		v24 = v24 or arg2;
		return false, v24;
	end;
	local fn7 = function(arg2)
		return arg2 == "[C]" or arg2 == "=[C]";
	end;
	local fn8 = function(arg2)
		if _type(arg2) ~= "function" then return false; end;
		if _type(v13) == "function" then
			local v25, v26, v27, v28 = _pcall(v13, arg2, "slf");
			if v25 and _type(v26) == "string" then
				if fn7(v26) then
					local flag12 = _type(v27) == "number";
					if flag12 or _type(flag12) == "table" then
						while true do
							if v27 > 0 then
								return false;
							elseif _type(flag12) ~= "table" then
								break;
							end;
						end;
					end;
					if v28 == nil or v28 == arg2 then return true; end;
				end;
				return false;
			end;
		end;
		return nil;
	end;
	local fn9 = function(arg2, arg3, arg4, arg5)
		local v25, v26 = _pcall(arg2, arg3);
		if not (v25 and _type(v26) == "table") then return false; end;
		local v27 = _rawget(v26, "what");
		local v28 = _rawget(v26, "func");
		local v29 = _rawget(v26, "source");
		local v30 = _rawget(v26, "currentline");
		local v31 = _rawget(v26, "nups");
		if v27 ~= arg4 or v28 ~= nil and v28 ~= arg3 then return false; end;
		if arg4 == "C" then
			local n3 = v31;
			while _type(v29) ~= "string" or fn7(v29) do
				if _type(v30) == "number" and v30 > 0 then
					return false;
				elseif not (arg5 and _type(n3) == "number") then
					return true;
				elseif n3 ~= 0 then
					return false;
				end;
				arg5 = false;
				if _type(false) ~= "nil" then
					return true;
				elseif _type ~= nil and _type ~= arg3 then
					return false;
				end;
				n3 = 0;
			end;
			return false;
		end;
		if _type(v29) == "string" and fn7(v29) then return false; end;
		return true;
	end;
	local fn10 = function()
		local tbl18 = {};
		if _type(v14) == "function" then
			tbl18[#tbl18 + 1] = v14;
		end;
		if _type(v15) == "function" and v15 ~= v14 then
			tbl18[#tbl18 + 1] = v15;
		end;
		if #tbl18 == 0 then return true; end;
		local n3 = 1337;
		local fn11 = function(arg2, arg3)
			return arg2, arg3, n3;
		end;
		local flag12 = typeof and typeof(game) == "Instance";
		for _, v25 in ipairs(tbl18) do
			if fn8(v25) == false then return fn6("non-native-getinfo"); end;
			if fn9(v25, _pcall, "C", true) then
				if fn9(v25, fn11, "Lua", false) then
					for _, v26 in ipairs(tbl14) do
						if fn9(v25, v26, "C", true) then continue; end;
						return fn6("hooked-native-getinfo");
					end;
					if flag12 then
						for _, v26 in ipairs(tbl17) do
							if fn9(v25, v26, "C", false) then continue; end;
							return fn6("hooked-service-getinfo");
						end;
					end;
					continue;
				end;
				return fn6("spoofed-getinfo-lua");
			end;
			return fn6("spoofed-getinfo-c");
		end;
		return true;
	end;
	local fn11 = function()
		for _, v25 in ipairs(tbl16) do
			local v26 = v25.fn;
			if _type(isfunctionhooked) == "function" then
				local v27, v28 = _pcall(isfunctionhooked, v26);
				if v27 and v28 == true then return fn6("hooked-internal"); end;
			end;
			if _type(v13) == "function" and v25.src ~= nil then
				local v27, v28, v29, v30 = _pcall(v13, v26, "sa");
				if not v27 or fn7(v28) or v28 ~= v25.src or v29 ~= v25.nparams or v30 ~= v25.vararg then
					return fn6("tampered-internal");
				end;
			end;
			if _type(v14) == "function" then
				if v25.giWhat == nil then continue; end;
				local v27, v28 = _pcall(v14, v26);
				local str7 = "tampered-internal-getinfo";
				if v27 then
					if _type(v28) == "table" then
						if _rawget(v28, "what") == "Lua" then
							if _rawget(v28, "func") == nil or _rawget(v28, "func") == v26 then
								local v29 = v25.giParams;
								if _rawget(v28, "numparams") == v29 then
									local v30 = v25.giVararg;
									if _rawget(v28, "is_vararg") == v30 then continue; end;
									return fn6(str7);
								end;
							end;
							return fn6(str7);
						end;
						return fn6(str7);
					end;
					return fn6(str7);
				end;
				return fn6(str7);
			end;
		end;
		return true;
	end;
	local v25;
	local fn12 = function()
		local flag12 = pcall ~= _pcall or xpcall ~= _xpcall or error ~= _error or type ~= _type or tostring ~= _tostring or tonumber ~= _tonumber or _rawget ~= _rawget or setmetatable ~= _setmetatable or _getmetatable ~= _getmetatable or print ~= v20 or _warn ~= _warn2 or getgenv ~= v21 or v22 ~= nil and _type(isfunctionhooked) ~= "function" or flag11 and isfunctionhooked ~= v22 or debug ~= v12 or (debug and debug.info) ~= v13 or (debug and debug.getinfo) ~= v14 or getinfo ~= v15 or hookfunction ~= v16 or replaceclosure ~= v17 or hookmetamethod ~= v18 or flag5 ~= nil and islclosure ~= flag5 or flag6 ~= nil and setfenv ~= flag6 or v23 ~= nil and getrawmetatable ~= v23 or flag10 ~= nil and newproxy ~= flag10 or task ~= _task or (task and task.spawn) ~= _spawn or (task and task.wait) ~= _task3 or (task and task.cancel) ~= cancel or string ~= v7 or table ~= v8;
		if flag12 or math ~= v9 or os ~= v10 or bit32 ~= v11 then return fn6("references"); end;
		for _, v26 in ipairs(tbl13) do
			if v26[1][v26[2]] ~= v26[3] then return fn6("references"); end;
		end;
		local str7 = "string-metatable-mismatch";
		local goTo, v26, v27, v28, v29, v30;
		if _type(isfunctionhooked) == "function" then
			local v31, v32 = _pcall(isfunctionhooked, function()
				return 1;
			end);
			if v31 and v32 == true then return fn6("broken-hookcheck"); end;
			local tbl18 = {
				v13, v14, v15, v22, flag5, flag6, v23, flag10,
				v16, v17, v18, _spawn, _task3, cancel, v21, v20,
				_warn2,
			};
			for i = 1, #tbl14 + #tbl18 do
				local v33 = tbl14[i] or tbl18[i - #tbl14];
				if _type(v33) == "function" then
					local v34, v35 = _pcall(isfunctionhooked, v33);
					if v34 and v35 == true then return fn6("hooked-function"); end;
				end;
			end;
			local n3 = v25 and #v25;
			if n3 then
				local n4 = n3 + 0;
				local n5 = 1;
				local n6 = 1;
				local v33, n7;
				local flag13 = false;
				local flag14 = false;
				local v34, n8, n9, n10, n11, n12;
				if n4 >= 1 then
					local flag15, v35;
					repeat
						local v36 = n5;
						local v37, v38 = _pcall(isfunctionhooked, v25[n5]);
						if v37 then
							v36 = v38;
							if v38 == true then return fn6("hooked-request"); end;
						end;
						v35 = v36;
						local n13 = n6 + 1;
						flag15 = n13 <= n4;
						n5 = n13;
						n6 = n13;
					until not flag15;
					v34 = n3;
					n8 = v35;
					n9 = 0;
					n10 = #tbl15 + 0;
				else
					n10 = #tbl15 + 0;
					n9 = 1;
					if n10 >= 1 then
						v34 = n3;
						n8 = 1;
						local v35, v36 = _pcall(isfunctionhooked, tbl15[1]);
						if v35 then
							v34 = n3;
							n8 = v36;
							if v36 == true then return fn6("hooked-ws"); end;
						end;
					else
						n11 = #tbl17 + 0;
						n12 = 1;
						if n11 >= 1 then
							v33 = n3;
							n7 = 1;
							local v35, v36 = _pcall(isfunctionhooked, tbl17[1]);
							if v35 then
								v33 = n3;
								n7 = v36;
								if v36 == true then
									flag14 = true;
								else
									flag13 = true;
								end;
							else
								flag13 = true;
							end;
						else
							if flag5 then
								for _, v35 in ipairs(tbl14) do
									local v36, v37 = _pcall(flag5, v35);
									if v36 and v37 == true then
										return fn6("lclosure-builtin");
									end;
								end;
							end;
							if flag6 then
								local v35 = n3;
								local v36, v37, flag15, v38, v39, v40;
								local flag16, v41, v42;
								for _, v43 in ipairs(tbl14) do
									local flag17 = false;
									if flag7 then
										local v44, v45 = _pcall(flag7, v43);
										local v46 = flag6;
										if v44 then
											v38 = v45;
											v39 = _pcall;
											v40 = v46;
											flag16 = _type(v45) == "table";
										else
											v41 = v35;
											v42 = v45;
											v36 = _pcall;
											v37 = v46;
											flag15 = v44;
											flag17 = true;
										end;
									else
										v42 = nil;
										v41 = v35;
										v36 = _pcall;
										v37 = flag6;
										flag15 = false;
										flag17 = true;
									end;
									if flag17 then
										v35 = v41;
										v38 = v42;
										v39 = v36;
										v40 = v37;
										flag16 = flag15;
									end;
									if v39(v40, v43, flag16 and v38 or {}) then
										return fn6("setfenv-builtin");
									end;
								end;
							end;
							for _, v35 in ipairs({
								"sub", "byte", "char", "format", "find", "gsub", "match", "lower",
								"rep",
							}) do
								if ("")[v35] ~= v7[v35] then
									return fn6(str7);
								end;
							end;
							local flag15 = false;
							if v23 then
								local v35;
								v35, v26 = _pcall(v23, "");
								if v35 then
									goTo = 3;
								else
									flag15 = true;
								end;
							else
								local v35;
								v35, v27 = _pcall(_getmetatable, "");
								if v35 then
									goTo = 2;
								else
									flag15 = true;
								end;
							end;
							if not (not flag15 or fn10() and fn11()) then
								return false, v24;
							end;
						end;
					end;
				end;
				if not n11 then
					local v35, v36;
					while true do
						v35 = v34;
						v36 = n8;
						local n13 = n9 + 1;
						n9 = n13;
						if not (n13 <= n10) then break; end;
						n8 = n13;
						local v37, v38 = _pcall(isfunctionhooked, tbl15[n13]);
						if v37 then
							n8 = v38;
							if v38 == true then return fn6("hooked-ws"); end;
						end;
					end;
					v33 = v35;
					n7 = v36;
					n11 = #tbl17 + 0;
					n12 = 0;
					flag13 = true;
				end;
				if flag13 then
					while true do
						local v35 = v33;
						local v36 = n7;
						local n13 = n12 + 1;
						n12 = n13;
						if not (n13 <= n11) then
							v28 = v36;
							v29 = v35;
							goTo = 1;
							break;
						end;
						n7 = n13;
						local v37, v38 = _pcall(isfunctionhooked, tbl17[n13]);
						if v37 then
							n7 = v38;
							if v38 == true then
								flag14 = true;
								break;
							end;
						end;
					end;
				end;
				if flag14 then return fn6("hooked-service"); end;
			else
				local n4 = #tbl15 + 0;
				local n5 = 1;
				local n6 = 1;
				local n7, n8, n9, v33, v34, goTo2;
				if n4 >= 1 then
					local flag13, v35;
					repeat
						local v36 = n5;
						local v37, v38 = _pcall(isfunctionhooked, tbl15[n5]);
						if v37 then
							v36 = v38;
							if v38 == true then return fn6("hooked-ws"); end;
						end;
						v35 = v36;
						local n10 = n6 + 1;
						flag13 = n10 <= n4;
						n5 = n10;
						n6 = n10;
					until not flag13;
					n7 = v35;
					n8 = #tbl17 + 0;
					n9 = 0;
					goTo2 = 1;
				else
					n8 = #tbl17 + 0;
					n9 = 1;
					if n8 >= 1 then
						n7 = 1;
						local v35, v36 = _pcall(isfunctionhooked, tbl17[1]);
						if v35 then
							n7 = v36;
							if v36 == true then return fn6("hooked-service"); end;
							goTo2 = 1;
						else
							goTo2 = 1;
						end;
					else
						if flag5 then
							for _, v35 in ipairs(tbl14) do
								local v36, v37 = _pcall(flag5, v35);
								if v36 and v37 == true then
									return fn6("lclosure-builtin");
								end;
							end;
						end;
						if flag6 then
							for _, v35 in ipairs(tbl14) do
								local v36, v37, v38, flag13;
								if flag7 then
									local v39, v40 = _pcall(flag7, v35);
									local v41 = flag6;
									if v39 then
										v36 = v40;
										v37 = _pcall;
										v38 = v41;
										flag13 = _type(v40) == "table";
									else
										v36 = v40;
										v37 = _pcall;
										v38 = v41;
										flag13 = v39;
									end;
								else
									local v39 = flag6;
									v36 = nil;
									v37 = _pcall;
									v38 = v39;
									flag13 = false;
								end;
								if v37(v38, v35, flag13 and v36 or {}) then
									return fn6("setfenv-builtin");
								end;
							end;
						end;
						for _, v35 in ipairs({ "sub", "byte", "char", "format", "find", "gsub", "match", "lower", "rep" }) do
							if ("")[v35] ~= v7[v35] then return fn6(str7); end;
						end;
						if v23 then
							local v35;
							v35, v33 = _pcall(v23, "");
							if v35 then
								goTo2 = 3;
							else
								if fn10() and fn11() then return true; end;
								return false, v24;
							end;
						else
							local v35;
							v35, v34 = _pcall(_getmetatable, "");
							if v35 then
								goTo2 = 2;
							else
								if fn10() and fn11() then return true; end;
								return false, v24;
							end;
						end;
					end;
				end;
				if goTo2 == 1 then
					local v35;
					while true do
						v35 = n7;
						local n10 = n9 + 1;
						n9 = n10;
						if not (n10 <= n8) then break; end;
						n7 = n10;
						local v36, v37 = _pcall(isfunctionhooked, tbl17[n10]);
						if v36 then
							n7 = v37;
							if v37 == true then return fn6("hooked-service"); end;
						end;
					end;
					if flag5 then
						for _, v36 in ipairs(tbl14) do
							local v37, v38 = _pcall(flag5, v36);
							if v37 and v38 == true then
								return fn6("lclosure-builtin");
							end;
						end;
					end;
					if flag6 then
						local v36 = v35;
						local v37, v38, flag13, v39, v40, v41;
						local flag14, v42, v43;
						for _, v44 in ipairs(tbl14) do
							local flag15 = false;
							if flag7 then
								local v45, v46 = _pcall(flag7, v44);
								local v47 = flag6;
								if v45 then
									v39 = v46;
									v40 = _pcall;
									v41 = v47;
									flag14 = _type(v46) == "table";
								else
									v42 = v36;
									v43 = v46;
									v37 = _pcall;
									v38 = v47;
									flag13 = v45;
									flag15 = true;
								end;
							else
								v43 = nil;
								v42 = v36;
								v37 = _pcall;
								v38 = flag6;
								flag13 = false;
								flag15 = true;
							end;
							if flag15 then
								v36 = v42;
								v39 = v43;
								v40 = v37;
								v41 = v38;
								flag14 = flag13;
							end;
							if v40(v41, v44, flag14 and v39 or {}) then
								return fn6("setfenv-builtin");
							end;
						end;
					end;
					for _, v36 in ipairs({ "sub", "byte", "char", "format", "find", "gsub", "match", "lower", "rep" }) do
						if ("")[v36] ~= v7[v36] then return fn6(str7); end;
					end;
					if v23 then
						local v36;
						v36, v33 = _pcall(v23, "");
						if v36 then
							goTo2 = 3;
						end;
					else
						local v36;
						v36, v34 = _pcall(_getmetatable, "");
						if v36 then
							goTo2 = 2;
						end;
					end;
				end;
				if goTo2 == 2 and _type(v34) == "table" and _rawget(v34, "__index") ~= v7 then
					return fn6("string-metatable");
				end;
				if goTo2 == 3 and _type(v33) == "table" then
					v30 = v33;
					goTo = 4;
				else
					goTo2 = 4;
				end;
				if goTo2 == 4 then
					if fn10() and fn11() then return true; end;
					return false, v24;
				end;
			end;
		else
			v28 = flag12;
			v29 = nil;
			goTo = 1;
		end;
		if goTo == 1 then
			if flag5 then
				for _, v31 in ipairs(tbl14) do
					local v32, v33 = _pcall(flag5, v31);
					if v32 and v33 == true then return fn6("lclosure-builtin"); end;
				end;
			end;
			if flag6 then
				local v31 = v29;
				local v32 = v28;
				local v33, v34, v35, flag13, v36, v37;
				local v38, flag14, v39, v40;
				for _, v41 in ipairs(tbl14) do
					local flag15 = false;
					if flag7 then
						local v42, v43 = _pcall(flag7, v41);
						local v44 = flag6;
						if v42 then
							v36 = v43;
							v37 = _pcall;
							v38 = v44;
							flag14 = _type(v43) == "table";
						else
							v39 = v32;
							v40 = v31;
							v33 = v43;
							v34 = _pcall;
							v35 = v44;
							flag13 = v42;
							flag15 = true;
						end;
					else
						v33 = nil;
						v39 = v32;
						v40 = v31;
						v34 = _pcall;
						v35 = flag6;
						flag13 = false;
						flag15 = true;
					end;
					if flag15 then
						v32 = v39;
						v31 = v40;
						v36 = v33;
						v37 = v34;
						v38 = v35;
						flag14 = flag13;
					end;
					if v37(v38, v41, flag14 and v36 or {}) then
						return fn6("setfenv-builtin");
					end;
				end;
			end;
			for _, v31 in ipairs({ "sub", "byte", "char", "format", "find", "gsub", "match", "lower", "rep" }) do
				if ("")[v31] ~= v7[v31] then return fn6(str7); end;
			end;
			if v23 then
				local v31;
				v31, v26 = _pcall(v23, "");
				if v31 then
					goTo = 3;
				else
					goTo = 6;
				end;
			else
				local v31;
				v31, v27 = _pcall(_getmetatable, "");
				if v31 then
					goTo = 2;
				else
					goTo = 6;
				end;
			end;
		end;
		if goTo == 2 then
			if _type(v27) == "table" and _rawget(v27, "__index") ~= v7 then
				return fn6("string-metatable");
			end;
			goTo = 6;
		end;
		if goTo == 3 then
			if _type(v26) == "table" then
				v30 = v26;
				goTo = 4;
			else
				goTo = 5;
			end;
		end;
		if goTo == 4 then
			local flag13, v31 = _pcall(v23, v30);
			if flag13 then
				flag13 = v31 ~= nil;
			end;
			if flag13 or _rawget(v30, "__index") ~= v7 then
				return fn6("string-metatable");
			end;
			goTo = 5;
		end;
		if goTo == 5 then
			goTo = 6;
		end;
		if goTo ~= 6 or fn10() and fn11() then return true; end;
		return false, v24;
	end;
	local v26;
	local fn13 = function()
		local v27 = os_clock();
		if _type(v27) ~= "number" or v27 ~= v27 or v27 == math.huge or v27 < 0 then
			return fn6("timing");
		end;
		if v26 and v27 < v26 then return fn6("timing"); end;
		v26 = v27;
		return true;
	end;
	local fn14 = function()
		local v27 = _pcall(function()
			_pcall();
		end);
		local v28;
		if v27 then
			v28 = v27;
		else
			v28 = _pcall(function()
				_xpcall();
			end);
		end;
		if v28 or _pcall(string_byte, {}) or _pcall(table_concat, 1) or _pcall(bit32_bxor, {}) or _pcall(_rawget, 1, "a") then
			return fn6("pcall-behavior");
		end;
		local v29, v30 = _xpcall(function()
			_error("hdp-probe", 0);
		end, function()
			return 29;
		end);
		if v29 then return fn6("xpcall"); end;
		if v30 ~= 29 then return fn6("xpcall"); end;
		local v31 = string_rep("a", 128);
		local tbl18 = {
			"01", "02", "03", "04", "05", "06", "07", "08",
			"09", "0a", "0b", "0c", "0d", "0e", "0f", "10",
		};
		if _tonumber("00ff", 16) ~= 255 or _tonumber("zzzz", 16) ~= nil or string_sub("abcd", 2, 3) ~= "bc" or string_sub(v31, 1, 64) ~= string_rep("a", 64)
			or string_format("%04x", 43981) ~= "abcd" or string_rep("ff", 4) ~= "ffffffff" or table_concat({ "00", "ff", "ab" }) ~= "00ffab"
			or table_concat(tbl18) ~= "0102030405060708090a0b0c0d0e0f10" or bit32_bxor(85, 0xFF) ~= 170 or bit32_bor(bit32_lshift(18, 8), 52) ~= 4660
		then
			return fn6("crypto-behavior");
		end;
		if _rawget(_setmetatable({}, {
			__index = function()
				return 1;
			end,
		}), "a") ~= nil then
			return fn6("rawget-behavior");
		end;
		if flag5 then
			local v32, v33 = _pcall(flag5, function()
				return 1;
			end);
			if v32 and v33 ~= true then return fn6("spoofed-islclosure"); end;
		end;
		if flag6 and not _pcall(flag6, function()
			return 1;
		end, {}) then
			return fn6("spoofed-setfenv");
		end;
		if flag10 then
			local v32 = flag10(true);
			local v33 = _getmetatable(v32);
			if _type(v33) == "table" then
				local v34;
				for _, v35 in ipairs({ "__index", "__tostring", "__newindex", "__namecall", "__call", "__len" }) do
					v33[v35] = function()
						v34 = v35;
						return "";
					end;
				end;
				for _, v35 in ipairs({ "sub", "byte", "char", "format", "find", "gsub", "match", "lower", "rep" }) do
					if not _pcall(v7[v35], v32) and v34 == nil then continue; end;
					return fn6("dummy-proxy-trap");
				end;
			end;
		end;
		return true;
	end;
	local v27;
	return {
		begin = function(arg2, arg3)
			local tbl18 = {};
			if n ~= 0 then return fn6("phase"); end;
			local flag12 = false;
			if v24 then
				return fn6("phase");
			elseif _type(arg2) ~= "table" or #arg2 == 0 then
				return fn6("missing-request");
			end;
			for i = 1, #arg2 do
				local v28 = arg2[i];
				if _type(v28) ~= "function" or tbl18[v28] then
					return fn6("invalid-request-set");
				end;
				tbl18[v28] = true;
				if fn8(v28) ~= false then
					flag12 = true;
				end;
			end;
			tbl15 = {};
			if _type(arg3) == "table" then
				for i = 1, #arg3 do
					if _type(arg3[i]) == "function" then
						tbl15[#tbl15 + 1] = arg3[i];
					end;
				end;
			end;
			for _, v28 in ipairs(tbl14) do
				if fn8(v28) == false then return fn6("native-function"); end;
			end;
			if typeof and typeof(game) == "Instance" then
				if not flag12 then return fn6("non-native-request"); end;
				for _, v28 in ipairs(tbl17) do
					if fn8(v28) == false then return fn6("non-native-service"); end;
				end;
			end;
			flag11 = _type(v22) == "function" and fn8(v22) == true;
			v25 = arg2;
			v27 = tbl18;
			if not (fn12() and fn13() and fn14()) then return false, v24; end;
			n = 1;
			return true;
		end,
		watch = function(arg2)
			if _type(arg2) == "function" then
				local tbl18 = { fn = arg2 };
				if _type(v13) == "function" then
					local v28, v29, v30, v31 = _pcall(v13, arg2, "sa");
					if v28 and _type(v29) == "string" then
						tbl18.src = v29;
						tbl18.nparams = v30;
						tbl18.vararg = v31;
					end;
				end;
				if _type(v14) == "function" then
					local v28, v29 = _pcall(v14, arg2);
					if v28 and _type(v29) == "table" then
						tbl18.giWhat = _rawget(v29, "what");
						tbl18.giParams = _rawget(v29, "numparams");
						tbl18.giVararg = _rawget(v29, "is_vararg");
					end;
				end;
				tbl16[#tbl16 + 1] = tbl18;
			end;
		end,
		watchService = function(arg2)
			if _type(arg2) == "function" then
				tbl17[#tbl17 + 1] = arg2;
			end;
		end,
		check = function()
			if v24 or n ~= 1 then
				local v28 = v24;
				return fn6(v28 or "integrity-phase");
			elseif fn12() and fn13() and fn14() then
				return true;
			end;
			return false, v24;
		end,
		request = function(arg2, arg3)
			local str7;
			if v24 then
				str7 = v24 or "request-phase";
			else
				local flag12 = false;
				while true do
					if n ~= 1 then
						flag12 = true;
						break;
					end;
					local flag13 = not (not v27 or v27[arg2] ~= true or not fn12()) and fn13();
					if not flag13 then
						flag12 = true;
					elseif type(flag13) == "nil" then
						continue;
					end;
					break;
				end;
				if flag12 then
					str7 = v24 or "request-phase";
				else
					local v28, v29 = _pcall(arg2, arg3);
					if not v24 and fn12() and fn13() then
						n2 += 1;
						return v28, v29;
					end;
					local v30 = v24;
					if v30 then
						str7 = v30 or "request-phase";
					else
						str7 = "tampered-during-request";
					end;
				end;
			end;
			return false, str7;
		end,
		finish = function()
			if v24 or n ~= 1 or n2 < 1 then
				fn6(v24 or "incomplete-flow");
			elseif fn12() then
				while true do
					if fn13() and fn14() then
						n = 2;
						break;
					end;
					return false, v24;
				end;
				return true;
			end;
			return false, v24;
		end,
		safeCall = _pcall,
		failure = function()
			return v24;
		end,
	};
end)(9829164);
fn3(v7);
fn3(v7.begin);
fn3(v7.check);
fn3(v7.request);
fn3(v7.finish);
local ok, result, result2 = pcall(function()
	return game:GetService("HttpService"), game:GetService("Workspace");
end);
local fn6 = function(arg)
	local fn7 = function()
		local _pairs = pairs;
		local _type = type;
		local _tostring = tostring;
		local _tonumber = tonumber;
		local v8 = _getmetatable;
		local _setmetatable = setmetatable;
		local _error = error;
		local _select = select;
		local math_floor = math.floor;
		local math_huge = math.huge;
		local string_rep = string.rep;
		local string_gsub = string.gsub;
		local string_sub = string.sub;
		local string_byte = string.byte;
		local string_char = string.char;
		local string_find = string.find;
		local string_len = string.len;
		local string_format = string.format;
		local string_match = string.match;
		local table_concat = table.concat;
		local tbl2 = { version = "dkjson 2.8" };
		local tbl3 = {};
		local v9;
		pcall(function()
			local v10 = v9("debug").getmetatable;
			if v10 then
				v8 = v10;
			end;
		end);
		tbl2.null = _setmetatable({}, {
			__tojson = function()
				return "null";
			end,
		});
		local fn8 = function(arg2)
			local n = 0;
			local n2 = 0;
			local n3 = 0;
			for k, v10 in _pairs(arg2) do
				if k == "n" and _type(v10) == "number" then
					if n2 < v10 then
						n = v10;
						n2 = v10;
					else
						n = v10;
					end;
					continue;
				end;
				if _type(k) ~= "number" or k < 1 or math_floor(k) ~= k then return false; end;
				if n2 < k then
					n2 = k;
				end;
				n3 += 1;
			end;
			if n2 > 10 and n < n2 and n3 * 2 < n2 then return false; end;
			return true, n2;
		end;
		local tbl4 = {
			["\""] = "\\\"",
			["\\"] = "\\\\",
			["\8"] = "\\b",
			["\12"] = "\\f",
			["\n"] = "\\n",
			["\r"] = "\\r",
			["\t"] = "\\t",
		};
		local fn9 = function(arg2)
			local v10 = tbl4[arg2];
			if v10 then return v10; end;
			local v11, v12, v13, v14 = string_byte(arg2, 1, 4);
			local n = v11 or 0;
			local n2 = v12 or 0;
			local n3 = v13 or 0;
			local n4 = v14 or 0;
			if not (n <= 127) then
				if n >= 192 and n <= 223 and n2 >= 128 then
					n = (n - 192) * 64 + n2 - 128;
				elseif n >= 224 and n <= 239 and n2 >= 128 and n3 >= 128 then
					n = ((n - 224) * 64 + n2 - 128) * 64 + n3 - 128;
				else
					if not (n >= 240 and n <= 247 and n2 >= 128 and n3 >= 128 and n4 >= 128) then
						return "";
					end;
					n = (((n - 240) * 64 + n2 - 128) * 64 + n3 - 128) * 64 + n4 - 128;
				end;
			end;
			local flag5 = not arg2;
			if flag5 then
				return string_format("\\u%.4x\\u%.4x", flag5, 56320 + n);
			elseif n <= 65535 then
				return string_format("\\u%.4x", n);
			elseif not (n <= 1114111) then
				return "";
			end;
			local n5 = n - 0x10000;
			return string_format("\\u%.4x\\u%.4x", 55296 + math_floor(n5 / 1024), 56320 + n5 % 1024);
		end;
		local fn10 = function(arg2, arg3, arg4)
			if not string_find(arg2, arg3) then return arg2; end;
			return string_gsub(arg2, arg3, arg4);
		end;
		local fn11 = function(arg2)
			local v10 = fn10(arg2, "[%z\1-\31\"\\\127]", fn9);
			if string_find(v10, "[\194\216\220\225\226\239]") then
				v10 = fn10(fn10(fn10(fn10(fn10(fn10(fn10(fn10(v10, "\194[\128-\159\173]", fn9), "\216[\128-\132]", fn9), "\u{70F}", fn9), "\225\158[\180\181]", fn9), "\226\128[\140-\143\168-\175]", fn9), "\226\129[\160-\175]", fn9), "\u{FEFF}", fn9), "\239\191[\176-\191]", fn9);
			end;
			return "\"" .. v10 .. "\"";
		end;
		tbl2.quotestring = fn11;
		local fn12 = function(arg2, arg3, arg4)
			local v10, v11 = string_find(arg2, arg3, 1, true);
			if not v10 then return arg2; end;
			return string_sub(arg2, 1, v10 - 1) .. arg4 .. string_sub(arg2, v11 + 1, -1);
		end;
		local v10, str7;
		local fn13 = function()
			v10 = string_match(_tostring(0.5), "([^05+])");
			str7 = "[^0-9%-%+eE" .. string_gsub(v10, "[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0") .. "]+";
		end;
		fn13();
		local fn14 = function(arg2)
			return fn12(fn10(_tostring(arg2), str7, ""), v10, ".");
		end;
		local fn15 = function(arg2)
			local v11 = _tonumber(fn12(arg2, ".", v10));
			if v11 then return v11; end;
			fn13();
			return (_tonumber(fn12(arg2, ".", v10)));
		end;
		local fn16 = function(arg2, arg3, arg4)
			arg3[arg4 + 1] = "\n";
			arg3[arg4 + 2] = string_rep("  ", arg2);
			return arg4 + 2;
		end;
		tbl2.addnewline = function(arg2)
			if arg2.indent then
				arg2.bufferlen = fn16(arg2.level or 0, arg2.buffer, arg2.bufferlen or #arg2.buffer);
			end;
		end;
		local fn17;
		local fn18 = function(arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11)
			local v11 = _type(arg2);
			if v11 ~= "string" and v11 ~= "number" then
				return nil, "type '" .. v11 .. "' is not supported as a key by JSON.";
			end;
			if arg4 then
				arg8 += 1;
				arg7[arg8] = ",";
			end;
			local v12;
			if arg5 then
				v12 = fn16(arg6, arg7, arg8);
			else
				v12 = arg8;
			end;
			arg7[v12 + 1] = fn11(arg2);
			arg7[v12 + 2] = ":";
			return fn17(arg3, arg5, arg6, arg7, v12 + 2, arg9, arg10, arg11);
		end;
		local fn19 = function(arg2, arg3, arg4)
			local v11 = arg4.bufferlen;
			if _type(arg2) == "string" then
				v11 += 1;
				arg3[v11] = arg2;
			end;
			return v11;
		end;
		local fn20 = function(arg2, arg3, arg4, arg5, arg6, arg7)
			local v11 = arg7 or arg2;
			local v12 = arg4.exception;
			if not v12 then return nil, v11; end;
			arg4.bufferlen = arg6;
			local v13, v14 = v12(arg2, arg3, arg4, v11);
			if v13 then
				return fn19(v13, arg5, arg4);
			elseif v14 then
				return nil, v14;
			end;
			return nil, v11;
		end;
		tbl2.encodeexception = function(arg2, arg3, arg4, arg5)
			return fn11("<" .. arg5 .. ">");
		end;
		fn17 = function(arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
			local v11 = _type(arg2);
			local v12 = v8(arg2);
			local flag5 = _type(v12) == "table";
			if flag5 then
				local v13 = v12 and v12.__tojson;
				if v13 then
					if arg7[arg2] then
						return fn20("reference cycle", arg2, arg9, arg5, arg6);
					end;
					arg7[arg2] = true;
					arg9.bufferlen = arg6;
					local v14, v15 = v13(arg2, arg9);
					if not v14 then
						return fn20("custom encoder failed", arg2, arg9, arg5, arg6, v15);
					end;
					arg7[arg2] = nil;
					return fn19(v14, arg5, arg9);
				end;
			else
				v12 = flag5;
			end;
			if arg2 == nil then
				local n = arg6 + 1;
				arg5[n] = "null";
				return n;
			elseif v11 == "number" then
				local n;
				if arg2 ~= arg2 or arg2 >= math_huge or math_huge <= -arg2 then
					n = arg6 + 1;
					arg5[n] = "null";
				else
					n = arg6 + 1;
					arg5[n] = fn14(arg2);
				end;
				return n;
			elseif v11 == "boolean" then
				local n = arg6 + 1;
				if arg2 then
					arg5[n] = "true";
				else
					arg5[n] = "false";
				end;
				return n;
			elseif v11 == "string" then
				local n = arg6 + 1;
				arg5[n] = fn11(arg2);
				return n;
			elseif v11 ~= "table" then
				return fn20("unsupported type", arg2, arg9, arg5, arg6, "type '" .. v11 .. "' is not supported by JSON.");
			elseif arg7[arg2] then
				return fn20("reference cycle", arg2, arg9, arg5, arg6);
			end;
			arg7[arg2] = true;
			local n = arg4 + 1;
			local v13, v14 = fn8(arg2);
			local n2;
			if v12 and v12.__jsontype == "object" or not v13 then
				local n3 = arg6 + 1;
				arg5[n3] = "{";
				local v15 = v12 and v12.__jsonorder or arg8;
				if v15 then
					local tbl5 = {};
					local flag6 = false;
					for i = 1, #v15 do
						local v16 = v15[i];
						local v17 = arg2[v16];
						if v17 ~= nil then
							tbl5[v16] = true;
							local v18, v19 = fn18(v16, v17, flag6, arg3, n, arg5, n3, arg7, arg8, arg9);
							if not v18 then return nil, v19; end;
							flag6 = true;
							n3 = v18;
						end;
					end;
					for k, v16 in _pairs(arg2) do
						if not tbl5[k] then
							local v17, v18 = fn18(k, v16, flag6, arg3, n, arg5, n3, arg7, arg8, arg9);
							if not v17 then return nil, v18; end;
							flag6 = true;
							n3 = v17;
						end;
					end;
				else
					local flag6 = false;
					for k, v16 in _pairs(arg2) do
						local v17, v18 = fn18(k, v16, flag6, arg3, n, arg5, n3, arg7, arg8, arg9);
						if not v17 then return nil, v18; end;
						flag6 = true;
						n3 = v17;
					end;
				end;
				if arg3 then
					n2 = fn16(n - 1, arg5, n3) + 1;
				else
					n2 = n3 + 1;
				end;
				arg5[n2] = "}";
			else
				local n3 = arg6 + 1;
				arg5[n3] = "[";
				for i = 1, v14 do
					local v15, v16 = fn17(arg2[i], arg3, n, arg5, n3, arg7, arg8, arg9);
					if not v15 then
						return nil, v16;
					elseif i < v14 then
						n3 = v15 + 1;
						arg5[n3] = ",";
					else
						n3 = v15;
					end;
				end;
				n2 = n3 + 1;
				arg5[n2] = "]";
			end;
			arg7[arg2] = nil;
			return n2;
		end;
		tbl2.encode = function(arg2, arg3)
			local tbl5 = arg3 or {};
			local v11 = tbl5.buffer;
			local tbl6 = v11 or {};
			tbl5.buffer = tbl6;
			fn13();
			local v12, v13 = fn17(arg2, tbl5.indent, tbl5.level or 0, tbl6, tbl5.bufferlen or 0, tbl5.tables or {}, tbl5.keyorder, tbl5);
			if not v12 then
				_error(v13, 2);
			elseif v11 == tbl6 then
				tbl5.bufferlen = v12;
				return true;
			else
				tbl5.bufferlen = nil;
				tbl5.buffer = nil;
				return table_concat(tbl6);
			end;
		end;
		local fn21 = function(arg2, arg3)
			local n = 1;
			local n2 = 0;
			local v11 = string_find(arg2, "\n", 1, true);
			while v11 and v11 < arg3 do
				n += 1;
				n2 = v11;
				v11 = string_find(arg2, "\n", v11 + 1, true);
			end;
			return string_format("line %d, column %d", n, arg3 - n2);
		end;
		local fn22 = function(arg2, arg3, arg4)
			return nil, string_len(arg2) + 1, "unterminated " .. arg3 .. " at " .. fn21(arg2, arg4);
		end;
		local fn23 = function(arg2, arg3)
			while true do
				local v11 = string_find(arg2, "%S", arg3);
				if not v11 then break; end;
				local v12 = string_sub(arg2, v11, v11 + 1);
				if v12 == "\239\187" and string_sub(arg2, v11 + 2, v11 + 2) == "\191" then
					arg3 = v11 + 3;
					continue;
				end;
				if v12 ~= "//" then
					if v12 ~= "/*" then return v11; end;
					local v13 = string_find(arg2, "*/", v11 + 2);
					if v13 then
						arg3 = v13 + 2;
						continue;
					end;
					break;
				end;
				arg3 = string_find(arg2, "[\n\r]", v11 + 2);
				if arg3 then continue; end;
				break;
			end;
			return nil;
		end;
		local tbl5 = {
			["\""] = "\"",
			["\\"] = "\\",
			["/"] = "/",
			b = "\8",
			f = "\12",
			n = "\n",
			r = "\r",
			t = "\t",
		};
		local fn24 = function(arg2)
			if arg2 < 0 then return nil; end;
			if arg2 <= 127 then
				return string_char(arg2);
			elseif arg2 <= 2047 then
				return string_char(192 + math_floor(arg2 / 64), 128 + math_floor(arg2) % 64);
			elseif arg2 <= 65535 then
				return string_char(224 + math_floor(arg2 / 4096), 128 + math_floor(arg2 / 64) % 64, 128 + math_floor(arg2) % 64);
			elseif not (arg2 <= 1114111) then
				return nil;
			end;
			local n = 240 + math_floor(arg2 / 0x40000);
			local n2 = 128 + math_floor(arg2 / 4096) % 64;
			local n3 = 128 + math_floor(arg2 / 64) % 64;
			if n3 <= -1 then return table.unpack(nil, 1, (nil).n); end;
			return string_char(n, n2, n3, 128 + math_floor(arg2) % 64);
		end;
		local fn25 = function(arg2, arg3)
			local n = arg3 + 1;
			local tbl6 = {};
			local n2 = 0;
			while true do
				local v11 = string_find(arg2, "[\"\\]", n);
				if not v11 then break; end;
				if n < v11 then
					n2 += 1;
					tbl6[n2] = string_sub(arg2, n, v11 - 1);
				end;
				if string_sub(arg2, v11, v11) ~= "\"" then
					local v12 = string_sub(arg2, v11 + 1, v11 + 1);
					local v13;
					if v12 == "u" then
						local v14 = _tonumber(string_sub(arg2, v11 + 2, v11 + 5), 16);
						if v14 then
							if v14 >= 55296 and v14 <= 56319 then
								if string_sub(arg2, v11 + 6, v11 + 7) == "\\u" then
									local v15 = _tonumber(string_sub(arg2, v11 + 8, v11 + 11), 16);
									if v15 and v15 >= 56320 and v15 <= 57343 then
										v13 = fn24((v14 - 55296) * 1024 + (v15 - 56320) + 0x10000);
										if v13 then
											n = v11 + 12;
										else
											n = v11 + 2;
											n2 += 1;
											tbl6[n2] = tbl5.u or "u";
											continue;
										end;
									else
										local v16 = fn24(v14);
										if v16 then
											n = v11 + 6;
											n2 += 1;
											tbl6[n2] = v16;
											continue;
										end;
										n = v11 + 2;
										n2 += 1;
										tbl6[n2] = tbl5.u or "u";
										continue;
									end;
								else
									v13 = fn24(v14);
									if v13 then
										n = v11 + 6;
									else
										n = v11 + 2;
										n2 += 1;
										tbl6[n2] = tbl5[v12] or v12;
										continue;
									end;
								end;
							else
								local v15 = fn24(v14);
								if v15 then
									n = v11 + 6;
									n2 += 1;
									tbl6[n2] = v15;
									continue;
								end;
								n = v11 + 2;
								n2 += 1;
								tbl6[n2] = tbl5.u or "u";
								continue;
							end;
						else
							n = v11 + 2;
							n2 += 1;
							tbl6[n2] = tbl5.u or "u";
							continue;
						end;
					else
						v13 = tbl5[v12] or v12;
						n = v11 + 2;
					end;
					n2 += 1;
					tbl6[n2] = v13;
					continue;
				end;
				local n3 = v11 + 1;
				if n2 ~= 1 then
					if n2 > 1 then return table_concat(tbl6), n3; end;
					return "", n3;
				end;
				return tbl6[1], n3;
			end;
			return fn22(arg2, "string", arg3);
		end;
		local fn26;
		local fn27 = function(arg2, arg3, arg4, arg5, arg6, arg7, arg8)
			local tbl6 = {};
			local n = arg5 + 1;
			if arg2 == "object" then
				_setmetatable(tbl6, arg7);
			else
				_setmetatable(tbl6, arg8);
			end;
			local n2 = 0;
			local v11;
			while true do
				v11 = fn23(arg4, n);
				if not v11 then return fn22(arg4, arg2, arg5); end;
				if string_sub(arg4, v11, v11) ~= arg3 then
					local v12, v13, v14 = fn26(arg4, v11, arg6, arg7, arg8);
					if v14 then return nil, v13, v14; end;
					n = fn23(arg4, v13);
					if n then
						local v15 = string_sub(arg4, n, n);
						if v15 == ":" then
							if v12 == nil then
								return nil, n, "cannot use nil as table index (at " .. fn21(arg4, n) .. ")";
							end;
							local v16 = fn23(arg4, n + 1);
							if not v16 then return fn22(arg4, arg2, arg5); end;
							local v17, v18, v19 = fn26(arg4, v16, arg6, arg7, arg8);
							if v19 then return nil, v18, v19; end;
							tbl6[v12] = v17;
							n = fn23(arg4, v18);
							if not n then return fn22(arg4, arg2, arg5); end;
							if string_sub(arg4, n, n) ~= "," then continue; end;
						else
							n2 += 1;
							tbl6[n2] = v12;
							if v15 ~= "," then continue; end;
						end;
						n += 1;
						continue;
					end;
					return fn22(arg4, arg2, arg5);
				end;
				break;
			end;
			return tbl6, v11 + 1;
		end;
		fn26 = function(arg2, arg3, arg4, arg5, arg6)
			local v11 = fn23(arg2, arg3 or 1);
			if not v11 then
				return nil, string_len(arg2) + 1, "no valid JSON value (reached the end)";
			end;
			local v12 = string_sub(arg2, v11, v11);
			if v12 == "{" then
				return fn27("object", "}", arg2, v11, arg4, arg5, arg6);
			end;
			if v12 == "[" then return fn27("array", "]", arg2, v11, arg4, arg5, arg6); end;
			if v12 == "\"" then return fn25(arg2, v11); end;
			local v13, v14 = string_find(arg2, "^%-?[%d%.]+[eE]?[%+%-]?%d*", v11);
			if v13 then
				local v15 = fn15(string_sub(arg2, v13, v14));
				if v15 then return v15, v14 + 1; end;
			end;
			local v15, v16 = string_find(arg2, "^%a%w*", v11);
			if v15 then
				local v17 = string_sub(arg2, v15, v16);
				if v17 == "true" then
					return true, v16 + 1;
				elseif v17 == "false" then
					return false, v16 + 1;
				elseif v17 == "null" then
					return arg4, v16 + 1;
				end;
			end;
			return nil, v11, "no valid JSON value at " .. fn21(arg2, v11);
		end;
		local fn28 = function(...)
			if not (_select("#", ...) > 0) then
				return { __jsontype = "object" }, { __jsontype = "array" };
			end;
			return ...;
		end;
		tbl2.decode = function(arg2, arg3, arg4, ...)
			local v11, v12 = fn28(...);
			return fn26(arg2, arg3, arg4, v11, v12);
		end;
		tbl2.use_lpeg = function()
			local v11 = v9("lpeg");
			if _type(v11.version) == "function" and v11.version() == "0.11" then
				_error("due to a bug in LPeg 0.11, it cannot be used for JSON matching");
			end;
			local v12 = v11.match;
			local v13 = v11.P;
			local v14 = v11.S;
			local v15 = v11.R;
			local fn29 = function(arg2, arg3, arg4, arg5)
				if not arg5.msg then
					arg5.msg = arg4 .. " at " .. fn21(arg2, arg3);
					arg5.pos = arg3;
				end;
				return false;
			end;
			local fn30 = function(arg2, arg3)
				return v11.Cmt(v11.Cc(arg2) * v11.Carg(2), fn29);
			end;
			local fn31 = function(arg2, arg3, arg4, arg5)
				return fn29(arg2, arg3 - 1, "unterminated " .. arg4, arg5);
			end;
			local n = v13("//") * (1 - v14("\n\r")) ^ 0;
			local n2 = v13("/*") * (1 - v13("*/")) ^ 0 * v13("*/");
			local n3 = (v14(" \n\r\t") + v13("\u{FEFF}") + n + n2) ^ 0;
			local fn32 = function(arg2, arg3)
				return v11.Cmt(v11.Cc(arg2) * v11.Carg(2), fn31);
			end;
			local n4 = 1 - v14("\"\\\n\r");
			local v16 = v13("\\");
			local v17 = v11.C;
			local v18 = v14("\"\\/bfnrt");
			local n5 = v16 * v17(v18 + fn30("unsupported escape sequence", 347281665)) / tbl5;
			local v19 = v15("09", "af", "AF");
			local fn33 = function(arg2)
				return fn24(_tonumber(arg2, 16));
			end;
			local n6 = v13("\\u") * v11.C(v19 * v19 * v19 * v19);
			local n7 = v11.Cmt(n6 * n6, function(arg2, arg3, arg4, arg5)
				local v20 = _tonumber(arg4, 16);
				local v21 = _tonumber(arg5, 16);
				if not (v20 >= 55296 and v20 <= 56319 and v21 >= 56320 and v21 <= 57343) then
					return false;
				end;
				return true, fn24((v20 - 55296) * 1024 + (v21 - 56320) + 0x10000);
			end) + n6 / fn33 + n5 + n4;
			local n8 = v13("\"") * (v11.Cs(n7 ^ 0) * v13("\"") + fn32("string", 507563053));
			local n9 = v13("-") ^ -1 * (v13("0") + v15("19") * v15("09") ^ 0) * (v13(".") * v15("09") ^ 0) ^ -1 * (v14("eE") * v14("+-") ^ -1 * v15("09") ^ 1) ^ -1 / fn15 + n8 + (v13("true") * v11.Cc(true) + v13("false") * v11.Cc(false) + v13("null") * v11.Carg(1));
			local v20 = v13("[");
			local n10;
			local v21 = v11.Cmt(v11.Carg(1) * v11.Carg(2), function(arg2, arg3, arg4, arg5)
				local tbl6 = {};
				local n11 = 0;
				local v21 = arg3;
				while true do
					local v22, v23, v24 = v12(n10, arg2, v21, arg4, arg5);
					if v23 == "end" then break; end;
					if v23 ~= "cont" then
						if v23 == "last" then
							tbl6[n11 + 1] = v22;
							return v24, _setmetatable(tbl6, arg5.arraymeta);
						end;
						return v24, _setmetatable(tbl6, arg5.arraymeta);
					end;
					n11 += 1;
					tbl6[n11] = v22;
					v21 = v24;
				end;
				return fn31(arg2, arg3, "array", arg5);
			end);
			local v22 = v11.Cmt;
			local n11;
			local n12 = n3 * (v20 * v21 + v13("{") * v22(v11.Carg(1) * v11.Carg(2), function(arg2, arg3, arg4, arg5)
				local tbl6 = {};
				local v23 = arg3;
				local v24, v25;
				local flag5 = false;
				local flag6 = false;
				while true do
					local v26;
					v24, v25, v26, v23 = v12(n11, arg2, v23, arg4, arg5);
					if v26 == "end" then
						break;
					elseif v26 == "cont" then
						tbl6[v24] = v25;
					elseif v26 == "last" then
						flag5 = true;
						break;
					elseif v26 ~= "cont" then
						flag6 = true;
						break;
					end;
				end;
				if flag5 then
					tbl6[v24] = v25;
				elseif not flag6 then
					return fn31(arg2, arg3, "object", arg5);
				end;
				return v23, _setmetatable(tbl6, arg5.objectmeta);
			end) + n9);
			local n13 = n12 + n3 * fn30("value expected", 347281665);
			local n14 = n8 + fn30("key expected", 347281665);
			local n15 = v13(-1) * v11.Cc("end");
			local v23 = fn30("invalid JSON", 347281665);
			n10 = (n12 * n3 * (v13(",") * v11.Cc("cont") + v13("]") * v11.Cc("last") + n15 + v23) + v11.Cc(nil) * (v13("]") * v11.Cc("empty") + n15 + v23)) * v11.Cp();
			local v24 = v11.Cg;
			local v25 = v13(":");
			local v26 = fn30("colon expected", 347281665);
			local v27 = v24(n3 * n14 * n3 * (v25 + v26) * n13);
			n11 = (v11.Cc(nil) * v11.Cc(nil) * v13("}") * v11.Cc("empty") + n15 + (v27 * n3 * (v13(",") * v11.Cc("cont") + v13("}") * v11.Cc("last") + n15 + v23) + v23)) * v11.Cp();
			local n16 = n13 * v11.Cp();
			tbl3.version = tbl2.version;
			tbl3.encode = tbl2.encode;
			tbl3.null = tbl2.null;
			tbl3.quotestring = tbl2.quotestring;
			tbl3.addnewline = tbl2.addnewline;
			tbl3.encodeexception = tbl2.encodeexception;
			tbl3.using_lpeg = true;
			tbl3.decode = function(arg2, arg3, arg4, ...)
				local v28, v29 = fn28(...);
				local tbl6 = { objectmeta = v28, arraymeta = v29 };
				local v30, v31 = v12(n16, arg2, arg3, arg4, tbl6);
				if not tbl6.msg then return v30, v31; end;
				return nil, tbl6.pos, tbl6.msg;
			end;
			tbl2.use_lpeg = function()
				return tbl3;
			end;
			tbl3.use_lpeg = tbl2.use_lpeg;
			return tbl3;
		end;
		return tbl2;
	end;
	local v8 = fn7(290835021);
	local fn8 = function()
		return function(arg2, arg3)
			local _type = type;
			local _error = error;
			local _pairs = pairs;
			local _setmetatable = setmetatable;
			local string_sub = string.sub;
			local string_byte = string.byte;
			local string_find = string.find;
			local string_match = string.match;
			local tbl2 = { __jsontype = "object" };
			local tbl3 = { __jsontype = "array" };
			local fn9 = function()
				_error("JSON_INVALID", 0);
			end;
			local fn10 = function(arg4)
				local n = 1;
				if #arg4 < 1 then return; end;
				local v9, v10, v11, v12 = string_byte(arg4, 1, 4);
				while true do
					local fn11 = function(arg5, arg6)
						return arg6 and arg6 >= 128 and arg6 <= 191;
					end;
					if v9 < 128 then
						n += 1;
					elseif v9 >= 194 and v9 <= 223 then
						if fn11(481746384, v10) then
							n += 2;
						elseif v9 >= 224 and (v9 ~= 237 or v10 < 160) then
							n += 3;
						elseif v9 >= 240 and (v9 ~= 244 or v10 < 144) then
							n += 4;
						else
							fn9();
						end;
					elseif v9 >= 224 and v9 <= 239 then
						if fn11(481746384, v10) and fn11(481746384, v11) and (v9 ~= 224 or v10 >= 160)
							and (v9 ~= 237 or v10 < 160)
						then
							n += 3;
						elseif v9 >= 240 and (v9 ~= 244 or v10 < 144) then
							n += 4;
						else
							fn9();
						end;
					elseif v9 >= 240 and v9 <= 244 and fn11(481746384, v10) and fn11(481746384, v11)
						and fn11(481746384, v12) and (v9 ~= 240 or v10 >= 144) and (v9 ~= 244 or v10 < 144)
					then
						n += 4;
					else
						fn9();
					end;
					if n > #arg4 then break; end;
					v9, v10, v11, v12 = string_byte(arg4, n, n + 3);
				end;
			end;
			return {
				encode = function(arg4)
					local tbl4 = {};
					local n = 0;
					local function fn11(arg5, arg6)
						n = 1;
						if arg6 ~= arg3.null and _type(arg6) ~= "boolean" then
							if _type(arg6) ~= "number" then
								if _type(arg6) ~= "string" then
									if _type(arg6) ~= "table" or tbl4[arg6] then
										fn9();
									end;
									local v9 = _getmetatable(arg6);
									if v9 and v9 ~= tbl2 and v9 ~= tbl3 then
										fn9();
									end;
									tbl4[arg6] = true;
									local tbl5 = {};
									local n2 = 0;
									local n3 = 0;
									local n4 = 0;
									for k, v10 in _pairs(arg6) do
										if _type(k) == "number" and k >= 1 and k == math.floor(k) then
											n2 += 1;
											n3 = math.max(n3, k);
										elseif _type(k) == "string" then
											n4 += 1;
											fn11(47503311, k, 1);
										else
											fn9();
										end;
										tbl5[k] = fn11(47503311, v10, 1);
									end;
									if n3 ~= n2 or n2 > 0 and n4 > 0 or v9 == tbl2 and n2 > 0
										or v9 == tbl3 and n4 > 0
									then
										fn9();
									end;
									tbl4[arg6] = nil;
									if not v9 then
										if n2 <= 0 then return _setmetatable(tbl5, tbl2); end;
										v9 = tbl3 or tbl2;
									end;
									return _setmetatable(tbl5, v9);
								end;
								n += #arg6;
								if n > 8192 then
									fn9();
								end;
								fn10(arg6);
								return arg6;
							end;
							if arg6 ~= arg6 or arg6 == math.huge or arg6 == -math.huge then
								fn9();
								return arg6;
							end;
						end;
						return arg6;
					end;
					local v9 = arg3.encode(fn11(47503311, arg4, 0));
					if #v9 > 8192 then
						fn9();
					end;
					return v9;
				end,
				decode = function(arg4)
					if _type(arg4) ~= "string" or #arg4 > 8192 then
						fn9();
					end;
					fn10(arg4);
					local n = 1;
					local n2 = #arg4;
					local fn11 = function(arg5)
						while n <= n2 and string_find(" \t\r\n", string_sub(arg4, n, n), 1, true) do
							n += 1;
						end;
					end;
					local fn12 = function(arg5)
						local v9 = n;
						if string_sub(arg4, v9, n) ~= "\"" then
							fn9();
						end;
						local v10 = n;
						repeat
							n += 1;
							local flag5 = false;
							while n <= n2 do
								local v11 = string_sub(arg4, n, n);
								if v11 == "\"" then
									n += 1;
									return string_sub(arg4, v10, n - 1);
								end;
								if string_byte(v11) < 32 then
									fn9();
								end;
								if v11 ~= "\\" then
									flag5 = true;
									break;
								end;
								local v12 = string_sub(arg4, n + 1, n + 1);
								if v12 == "u" then
									local v13 = string_sub(arg4, n + 2, n + 5);
									if #v13 ~= 4 or string_find(v13, "[^0-9a-fA-F]") then
										fn9();
									end;
									local v14 = tonumber(v13, 16);
									n += 6;
									if v14 >= 55296 and v14 <= 56319 then
										local v15 = string_sub(arg4, n + 2, n + 5);
										if string_sub(arg4, n, n + 1) ~= "\\u" or #v15 ~= 4 or string_find(v15, "[^0-9a-fA-F]")
										then
											fn9();
										end;
										local v16 = tonumber(v15, 16);
										if v16 < 56320 or v16 > 57343 then
											fn9();
										end;
										n += 6;
										continue;
									elseif not (v14 >= 56320 and v14 <= 57343) then
										continue;
									end;
								elseif v12 ~= "" and string_find("\"\\/bfnrt", v12, 1, true) then
									n += 2;
									continue;
								end;
								fn9();
							end;
						until not flag5;
						fn9();
					end;
					local function fn13()
						fn11(462789796);
						local v9 = string_sub(arg4, 1, 1);
						if v9 == "\"" then
							fn12(432213834);
							return 164600422;
						elseif v9 == "{" or v9 == "[" then
							local flag5 = v9 == "{";
							local tbl4 = {};
							local str7 = flag5 and "}" or "]";
							n = 2;
							fn11(462789796);
							if string_sub(arg4, n, n) == str7 then
								n += 1;
								return 164600422;
							end;
							while true do
								if not flag5 then
									while true do
										fn13(1, 417760199);
										fn11(462789796);
										local v10 = string_sub(arg4, n, n);
										n += 1;
										if v10 == str7 then
											return 164600422;
										elseif v10 == "," then
											break;
										end;
										fn9();
									end;
									continue;
								end;
								local flag6;
								repeat
									fn11(462789796);
									local v10 = arg3.decode(fn12(432213834));
									if tbl4[v10] then
										fn9();
									end;
									tbl4[v10] = true;
									fn11(462789796);
									if string_sub(arg4, n, n) ~= ":" then
										fn9();
									end;
									n += 1;
									while true do
										fn13(1, 417760199);
										fn11(462789796);
										local v11 = string_sub(arg4, n, n);
										n += 1;
										if v11 == str7 then
											return 164600422;
										elseif v11 == "," then
											flag6 = true;
											break;
										end;
										fn9();
										if flag5 then break; end;
									end;
								until flag6;
							end;
						end;
						for _, v10 in ipairs({ "true", "false", "null" }) do
							if string_sub(arg4, 1, 1 + #v10 - 1) == v10 then
								n = 1 + #v10;
								return 164600422;
							end;
						end;
						if v9 == "-" then
							n = 2;
						end;
						local v10 = string_sub(arg4, n, n);
						if v10 == "0" then
							n += 1;
						elseif string_match(v10, "[1-9]") then
							repeat
								n += 1;
							until not string_match(string_sub(arg4, n, n), "%d");
						else
							fn9();
						end;
						if string_sub(arg4, n, n) == "." then
							n += 1;
							if not string_match(string_sub(arg4, n, n), "%d") then
								fn9();
							end;
							repeat
								n += 1;
							until not string_match(string_sub(arg4, n, n), "%d");
						end;
						local v11 = string_sub(arg4, n, n);
						if v11 == "e" or v11 == "E" then
							n += 1;
							local v12 = string_sub(arg4, n, n);
							if v12 == "+" or v12 == "-" then
								n += 1;
							end;
							if not string_match(string_sub(arg4, n, n), "%d") then
								fn9();
							end;
							repeat
								n += 1;
							until not string_match(string_sub(arg4, n, n), "%d");
						end;
						local v12 = tonumber(string_sub(arg4, 1, n - 1));
						if not (v12 and v12 ~= math.huge and v12 ~= -math.huge) then
							fn9();
						end;
						return 164600422;
					end;
					bit32.bxor(fn13(0, 417760199), 0x125A06C2);
					fn11(0x10000);
					if n <= n2 then
						fn9();
					end;
					local v9, v10, v11 = arg3.decode(arg4, 1, arg3.null, tbl2, tbl3);
					if v11 then
						fn9();
					end;
					return v9;
				end,
				null = arg3.null,
				object = function(arg4)
					return _setmetatable(arg4 or {}, tbl2);
				end,
				array = function(arg4)
					return _setmetatable(arg4 or {}, tbl3);
				end,
			};
		end;
	end;
	local v9 = fn8(151607723)(227424440, v8);
	local v10 = _getmetatable(v9.object());
	return function(arg2)
		local v11 = v9.decode(arg2);
		if type(v11) ~= "table" or _getmetatable(v11) ~= v10 then
			error("Invalid whitelist JSON object.", 0);
		end;
		return setmetatable(v11, nil);
	end;
end;
local v8 = fn6(6346070);
local fn7 = function()
	if not ok then return ok; end;
	local flag5 = result ~= nil;
	if not flag5 then return flag5; end;
	local flag6 = result2 ~= nil;
	if not flag6 then
		return flag6;
	elseif type(result.JSONEncode) ~= "function" or type(result.GenerateGUID) ~= "function" or type(result2.GetServerTimeNow) ~= "function"
		or type(task) ~= "table" or type(task.spawn) ~= "function"
	then
		return false;
	end;
	return type(task.wait) == "function";
end;
if not fn7() then
	_warn("[Chuoi Hub] Required HTTP, JSON, task or server clock API is unavailable.");
	return false;
end;
local tbl2 = {};
local fn8 = function(arg, arg2)
	if type(arg2) == "function" then
		for _, v9 in ipairs(tbl2) do
			if v9 ~= arg2 then continue; end;
			return;
		end;
		tbl2[#tbl2 + 1] = arg2;
	end;
end;
fn8(304759722, request);
fn8(304759722, http_request);
fn8(304759722, type(syn) == "table" and syn.request);
fn8(0x1122A43AA, type(http) == "table" and http.request);
if #tbl2 == 0 then
	_warn("[Chuoi Hub] Executor HTTP request API is unavailable.");
	return false;
end;
local v9 = _rawget(v4, "__BANANA_HDP_STATE");
local v10;
if type(v9) == "table" and _getmetatable(v9) == nil then
	v10 = v9;
else
	local tbl3 = {};
	_rawset(v4, "__BANANA_HDP_STATE", tbl3);
	v10 = tbl3;
end;
local v11 = _rawget(v10, "route:autobounty");
if type(v11) == "table" and _rawget(v11, "game") == game then
	local v12 = _rawget(v11, "startedAt");
	if _rawget(v11, "ready") == true or fn(v12) and v12 <= v2 and v2 - v12 < 45 then
		return false;
	end;
end;
local tbl3 = { game = game, startedAt = v2 };
_rawset(v10, "route:autobounty", tbl3);
local n = v2 + 45;
local flag5 = false;
local n2 = 0;
local n3 = 0;
local v12;
local fn9 = function(arg)
	flag5 = false;
	v12 = nil;
	if _rawget(v10, str2) == tbl3 then
		_rawset(v10, str2, nil);
	end;
	_warn(str6 .. tostring(arg or "Whitelist authorization failed."));
	return false;
end;
local fn10 = function()
	local tbl4 = {};
	local fn11 = function(arg)
		local tbl5 = {};
		local v13 = setmetatable({}, tbl5);
		tbl5.__index = function(arg2, arg3)
			local v14 = arg(arg3);
			v13[arg3] = v14;
			return v14;
		end;
		return v13;
	end;
	local fn12 = function(arg, arg2, arg3)
		return function(arg4, arg5)
			local n4 = 0;
			local n5 = 1;
			while arg4 ~= 0 and arg5 ~= 0 do
				local n6 = arg4 % arg2;
				local n7 = arg5 % arg2;
				n4 += arg[n6][n7] * n5;
				arg4 = (arg4 - n6) / arg2;
				arg5 = (arg5 - n7) / arg2;
				n5 *= arg2;
			end;
			return n4 + (arg4 + arg5) * n5;
		end;
	end;
	local v13 = (function(arg)
		local v13 = fn12(arg, 2, 445867539);
		local v14 = fn11(function(arg2)
			return fn11(function(arg3)
				return v13(arg2, arg3);
			end);
		end);
		return fn12(v14, 2 ^ (arg.n or 1), 445867539);
	end)({ [0] = { [0] = 0, 1 }, { [0] = 1, 0 }, n = 4 }, 127456816);
	local function fn13(arg, arg2, arg3, ...)
		if arg2 then
			local v14 = v13(arg % 0x100000000, arg2 % 0x100000000);
			if not arg3 then return v14; end;
			return (fn13(v14, arg3, ...));
		elseif not arg then
			return 0;
		end;
		return arg % 0x100000000;
	end;
	local fn14 = function(arg, arg2, arg3, ...)
		if arg2 then
			local n4 = arg % 0x100000000;
			local n5 = arg2 % 0x100000000;
			local n6 = (n4 + n5 - v13(n4, n5)) / 2;
			if not arg3 then return n6; end;
			return (bit32_band(n6, arg3, ...));
		elseif not arg then
			return 0xFFFFFFFF;
		end;
		return arg % 0x100000000;
	end;
	local fn15 = function(arg)
		return (-1 - arg) % 0x100000000;
	end;
	local fn16 = function(arg, arg2)
		if arg2 < 0 then return lshift(arg, -arg2); end;
		return math.floor(arg % 0x100000000 / 2 ^ arg2);
	end;
	local fn17 = function(arg, arg2)
		if arg2 > 31 or arg2 < -31 then return 0; end;
		return fn16(arg % 0x100000000, arg2);
	end;
	local fn18 = function(arg, arg2)
		if arg2 < 0 then return fn17(arg, -arg2); end;
		return arg * 2 ^ arg2 % 0x100000000;
	end;
	local fn19 = function(arg, arg2)
		local n4 = arg % 0x100000000;
		local n5 = arg2 % 32;
		local v14 = fn14(n4, 2 ^ n5 - 1);
		return fn17(n4, n5) + fn18(v14, 32 - n5);
	end;
	local fn20, fn21, fn22, v14, v15, tbl5;
	local fn23, fn24, fn25;
	if not (bit32 and bit32.band) then
		v14 = fn15;
		v15 = fn19;
		tbl5 = {
			0x428A2F98, 0x71374491, 0xB5C0FBCF, 0xE9B5DBA5, 0x3956C25B, 0x59F111F1, 0x923F82A4, 0xAB1C5ED5,
			0xD807AA98, 0x12835B01, 0x243185BE, 0x550C7DC3, 0x72BE5D74, 0x80DEB1FE, 0x9BDC06A7, 0xC19BF174,
			0xE49B69C1, 0xEFBE4786, 0x0FC19DC6, 0x240CA1CC, 0x2DE92C6F, 0x4A7484AA, 0x5CB0A9DC, 0x76F988DA,
			0x983E5152, 0xA831C66D, 0xB00327C8, 0xBF597FC7, 0xC6E00BF3, 0xD5A79147, 0x06CA6351, 0x14292967,
			0x27B70A85, 0x2E1B2138, 0x4D2C6DFC, 0x53380D13, 0x650A7354, 0x766A0ABB, 0x81C2C92E, 0x92722C85,
			0xA2BFE8A1, 0xA81A664B, 0xC24B8B70, 0xC76C51A3, 0xD192E819, 0xD6990624, 0xF40E3585, 0x106AA070,
			0x19A4C116, 0x1E376C08, 0x2748774C, 0x34B0BCB5, 0x391C0CB3, 0x4ED8AA4A, 0x5B9CCA4F, 0x682E6FF3,
			0x748F82EE, 0x78A5636F, 0x84C87814, 0x8CC70208, 0x90BEFFFA, 0xA4506CEB, 0xBEF9A3F7, 0xC67178F2,
		};
		fn23 = function(arg)
			return (string.gsub(arg, ".", function(arg2)
				return string.format("%02x", string.byte(arg2));
			end));
		end;
		fn24 = function(arg, arg2)
			local str7 = "";
			for i = 1, arg2 do
				local n4 = arg % 256;
				str7 = string.char(n4) .. str7;
				arg = (arg - n4) / 256;
			end;
			return str7;
		end;
		fn25 = function(arg, arg2)
			local n4 = 0;
			for i = arg2, arg2 + 3 do
				n4 = n4 * 256 + string.byte(arg, i);
			end;
			return n4;
		end;
		fn20 = function(arg, arg2)
			local v16 = fn24(8 * arg2, 8);
			local str7 = arg .. "\128" .. string.rep("\0", (64 - (arg2 + 9) % 64) % 64) .. v16;
			assert(#str7 % 64 == 0);
			return str7;
		end;
		fn21 = function(arg)
			arg[1] = 1779033703;
			arg[2] = 0xBB67AE85;
			arg[3] = 1013904242;
			arg[4] = 0xA54FF53A;
			arg[5] = 1359893119;
			arg[6] = 0x9B05688C;
			arg[7] = 528734635;
			arg[8] = 1541459225;
			return arg;
		end;
		fn22 = function(arg, arg2, arg3)
			local tbl6 = {};
			for i = 1, 16 do
				tbl6[i] = fn25(arg, arg2 + (i - 1) * 4);
			end;
			for i = 17, 64 do
				local v16 = tbl6[i - 15];
				local v17 = fn13(v15(v16, 7), v15(v16, 18), fn17(v16, 3));
				local v18 = tbl6[i - 2];
				tbl6[i] = tbl6[i - 16] + v17 + tbl6[i - 7] + fn13(v15(v18, 17), v15(v18, 19), fn17(v18, 10));
			end;
			local n4 = arg3[1];
			local v16 = arg3[2];
			local v17 = arg3[3];
			local v18 = arg3[4];
			local v19 = arg3[5];
			local v20 = arg3[6];
			local v21 = arg3[7];
			local v22 = arg3[8];
			for i = 1, 64 do
				local v23 = fn13;
				local n5 = fn13(v15(n4, 2), v15(n4, 13), v15(n4, 22)) + v23(fn14(n4, v16), fn14(n4, v17), fn14(v16, v17));
				local v24 = fn13;
				local v25 = fn14;
				local n6 = v22 + fn13(v15(v19, 6), v15(v19, 11), v15(v19, 25)) + v24(fn14(v19, v20), v25(v14(v19), v21)) + tbl5[i] + tbl6[i];
				local n7 = v18 + n6;
				v22 = v21;
				v18 = v17;
				v21 = v20;
				v17 = v16;
				v20 = v19;
				v16 = n4;
				v19 = n7;
				n4 = n6 + n5;
			end;
			arg3[1] = fn14(arg3[1] + n4);
			arg3[2] = fn14(arg3[2] + v16);
			arg3[3] = fn14(arg3[3] + v17);
			arg3[4] = fn14(arg3[4] + v18);
			arg3[5] = fn14(arg3[5] + v19);
			arg3[6] = fn14(arg3[6] + v20);
			arg3[7] = fn14(arg3[7] + v21);
			arg3[8] = fn14(arg3[8] + v22);
		end;
		tbl4.sha256 = function(arg)
			local v16 = fn20(arg, #arg);
			local v17 = fn21({});
			for i = 1, #v16, 64 do
				fn22(v16, i, v17);
			end;
			return fn23(fn24(v17[1], 4) .. fn24(v17[2], 4) .. fn24(v17[3], 4) .. fn24(v17[4], 4) .. fn24(v17[5], 4) .. fn24(v17[6], 4) .. fn24(v17[7], 4) .. fn24(v17[8], 4));
		end;
		return tbl4;
	elseif bit32.rrotate then
		fn13 = bit32.bxor;
		fn14 = bit32.band;
		fn17 = bit32.rshift;
		fn18 = bit32.lshift;
		v14 = bit32.bnot;
		v15 = bit32.rrotate;
	else
		v14 = fn15;
		v15 = fn19;
	end;
	tbl5 = {
		0x428A2F98, 0x71374491, 0xB5C0FBCF, 0xE9B5DBA5, 0x3956C25B, 0x59F111F1, 0x923F82A4, 0xAB1C5ED5,
		0xD807AA98, 0x12835B01, 0x243185BE, 0x550C7DC3, 0x72BE5D74, 0x80DEB1FE, 0x9BDC06A7, 0xC19BF174,
		0xE49B69C1, 0xEFBE4786, 0x0FC19DC6, 0x240CA1CC, 0x2DE92C6F, 0x4A7484AA, 0x5CB0A9DC, 0x76F988DA,
		0x983E5152, 0xA831C66D, 0xB00327C8, 0xBF597FC7, 0xC6E00BF3, 0xD5A79147, 0x06CA6351, 0x14292967,
		0x27B70A85, 0x2E1B2138, 0x4D2C6DFC, 0x53380D13, 0x650A7354, 0x766A0ABB, 0x81C2C92E, 0x92722C85,
		0xA2BFE8A1, 0xA81A664B, 0xC24B8B70, 0xC76C51A3, 0xD192E819, 0xD6990624, 0xF40E3585, 0x106AA070,
		0x19A4C116, 0x1E376C08, 0x2748774C, 0x34B0BCB5, 0x391C0CB3, 0x4ED8AA4A, 0x5B9CCA4F, 0x682E6FF3,
		0x748F82EE, 0x78A5636F, 0x84C87814, 0x8CC70208, 0x90BEFFFA, 0xA4506CEB, 0xBEF9A3F7, 0xC67178F2,
	};
	fn23 = function(arg)
		return (string.gsub(arg, ".", function(arg2)
			return string.format("%02x", string.byte(arg2));
		end));
	end;
	fn24 = function(arg, arg2)
		local str7 = "";
		for i = 1, arg2 do
			local n4 = arg % 256;
			str7 = string.char(n4) .. str7;
			arg = (arg - n4) / 256;
		end;
		return str7;
	end;
	fn25 = function(arg, arg2)
		local n4 = 0;
		for i = arg2, arg2 + 3 do
			n4 = n4 * 256 + string.byte(arg, i);
		end;
		return n4;
	end;
	fn20 = function(arg, arg2)
		local v16 = fn24(8 * arg2, 8);
		local str7 = arg .. "\128" .. string.rep("\0", (64 - (arg2 + 9) % 64) % 64) .. v16;
		assert(#str7 % 64 == 0);
		return str7;
	end;
	fn21 = function(arg)
		arg[1] = 1779033703;
		arg[2] = 0xBB67AE85;
		arg[3] = 1013904242;
		arg[4] = 0xA54FF53A;
		arg[5] = 1359893119;
		arg[6] = 0x9B05688C;
		arg[7] = 528734635;
		arg[8] = 1541459225;
		return arg;
	end;
	fn22 = function(arg, arg2, arg3)
		local tbl6 = {};
		for i = 1, 16 do
			tbl6[i] = fn25(arg, arg2 + (i - 1) * 4);
		end;
		for i = 17, 64 do
			local v16 = tbl6[i - 15];
			local v17 = fn13(v15(v16, 7), v15(v16, 18), fn17(v16, 3));
			local v18 = tbl6[i - 2];
			tbl6[i] = tbl6[i - 16] + v17 + tbl6[i - 7] + fn13(v15(v18, 17), v15(v18, 19), fn17(v18, 10));
		end;
		local n4 = arg3[1];
		local v16 = arg3[2];
		local v17 = arg3[3];
		local v18 = arg3[4];
		local v19 = arg3[5];
		local v20 = arg3[6];
		local v21 = arg3[7];
		local v22 = arg3[8];
		for i = 1, 64 do
			local v23 = fn13;
			local n5 = fn13(v15(n4, 2), v15(n4, 13), v15(n4, 22)) + v23(fn14(n4, v16), fn14(n4, v17), fn14(v16, v17));
			local v24 = fn13;
			local v25 = fn14;
			local n6 = v22 + fn13(v15(v19, 6), v15(v19, 11), v15(v19, 25)) + v24(fn14(v19, v20), v25(v14(v19), v21)) + tbl5[i] + tbl6[i];
			local n7 = v18 + n6;
			v22 = v21;
			v18 = v17;
			v21 = v20;
			v17 = v16;
			v20 = v19;
			v16 = n4;
			v19 = n7;
			n4 = n6 + n5;
		end;
		arg3[1] = fn14(arg3[1] + n4);
		arg3[2] = fn14(arg3[2] + v16);
		arg3[3] = fn14(arg3[3] + v17);
		arg3[4] = fn14(arg3[4] + v18);
		arg3[5] = fn14(arg3[5] + v19);
		arg3[6] = fn14(arg3[6] + v20);
		arg3[7] = fn14(arg3[7] + v21);
		arg3[8] = fn14(arg3[8] + v22);
	end;
	tbl4.sha256 = function(arg)
		local v16 = fn20(arg, #arg);
		local v17 = fn21({});
		for i = 1, #v16, 64 do
			fn22(v16, i, v17);
		end;
		return fn23(fn24(v17[1], 4) .. fn24(v17[2], 4) .. fn24(v17[3], 4) .. fn24(v17[4], 4) .. fn24(v17[5], 4) .. fn24(v17[6], 4) .. fn24(v17[7], 4) .. fn24(v17[8], 4));
	end;
	return tbl4;
end;
local v13 = fn10();
fn3(v13);
fn3(v13.sha256);
local fn11 = function(arg)
	if fn2(arg, 512) then
		local tbl4 = {};
		for i = 1, 128 do
			local n4 = #arg - (i - 1) * 4;
			tbl4[i] = tonumber(arg:sub(n4 - 3, n4), 16);
		end;
		if tbl4[1] % 2 ~= 0 and not (tbl4[128] < 32768) then
			local v14 = tbl4[1];
			local n4 = 0x10000;
			local n5 = 1;
			local n6 = 0;
			if v14 ~= 0 then
				repeat
					local v15 = math.floor(n4 / v14);
					local n7 = n6 - v15 * n5;
					local n8 = n4 - v15 * v14;
					n4 = v14;
					n6 = n5;
					v14 = n8;
					n5 = n7;
				until v14 == 0;
				if n4 == 1 then
					local n7 = (0x10000 - n6 % 0x10000) % 0x10000;
					local fn12 = function(arg2, arg3)
						for i = 128, 1, -1 do
							if arg2[i] ~= arg3[i] then
								if arg2[i] < arg3[i] then return -1; end;
								return 1;
							end;
						end;
						return 0;
					end;
					local fn13 = function(arg2, arg3)
						local n8 = 0;
						for i = 1, 128 do
							local n9 = arg2[i] - arg3[i] - n8;
							if n9 < 0 then
								n9 += 0x10000;
								n8 = 1;
							else
								n8 = 0;
							end;
							arg2[i] = n9;
						end;
					end;
					local tbl5 = { 1 };
					for i = 2, 128 do
						tbl5[i] = 0;
					end;
					for i = 1, 4096 do
						local n8 = 0;
						for i2 = 1, 128 do
							local n9 = tbl5[i2] * 2 + n8;
							n8 = math.floor(n9 / 0x10000);
							tbl5[i2] = n9 % 0x10000;
						end;
						if n8 == 0 and not (fn12(tbl5, tbl4) >= 0) then continue; end;
						fn13(tbl5, tbl4);
					end;
					return {
						base = 0x10000,
						limbCount = 128,
						modulus = tbl4,
						nPrime = n7,
						r2 = tbl5,
						compare = fn12,
						subtract = fn13,
					};
				end;
			end;
		end;
	end;
	return nil;
end;
fn3(fn11);
local fn12 = function(arg, arg2, arg3)
	if arg and fn2(arg2, 512) and type(arg3) == "string" then
		local v14 = arg.base;
		local v15 = arg.limbCount;
		local v16 = arg.modulus;
		local tbl4 = {};
		for i = 1, v15 do
			local n4 = #arg2 - (i - 1) * 4;
			tbl4[i] = tonumber(arg2:sub(n4 - 3, n4), 16);
		end;
		if not (arg.compare(tbl4, v16) >= 0) then
			local fn13 = function(arg4, arg5, arg6)
				local tbl5 = {};
				for i = 1, v15 * 2 + 2 do
					tbl5[i] = 0;
				end;
				for i = 1, v15 do
					local v17 = arg5[i];
					local n4 = 0;
					for i2 = 1, v15 do
						local n5 = i + i2 - 1;
						local n6 = tbl5[n5] + v17 * arg6[i2] + n4;
						n4 = math.floor(n6 / v14);
						tbl5[n5] = n6 % v14;
					end;
					local n5 = i + v15;
					if n4 ~= 0 then
						repeat
							local n6 = tbl5[n5] + n4;
							n4 = math.floor(n6 / v14);
							tbl5[n5] = n6 % v14;
							n5 += 1;
						until n4 == 0;
					end;
				end;
				for i = 1, v15 do
					local n4 = tbl5[i] * arg.nPrime % v14;
					local n5 = 0;
					for i2 = 1, v15 do
						local n6 = i + i2 - 1;
						local n7 = tbl5[n6] + n4 * v16[i2] + n5;
						n5 = math.floor(n7 / v14);
						tbl5[n6] = n7 % v14;
					end;
					local n6 = i + v15;
					if n5 ~= 0 then
						repeat
							local n7 = tbl5[n6] + n5;
							n5 = math.floor(n7 / v14);
							tbl5[n6] = n7 % v14;
							n6 += 1;
						until n5 == 0;
					end;
				end;
				local tbl6 = {};
				local n4;
				repeat
					for i = 1, v15 do
						tbl6[i] = tbl5[v15 + i];
					end;
					n4 = v15 * 2;
				until arg5;
				if tbl5[n4 + 1] ~= 0 or arg.compare(tbl6, v16) >= 0 then
					arg.subtract(tbl6, v16);
				end;
				return tbl6;
			end;
			local v17 = fn13(42104472, tbl4, arg.r2);
			local v18 = v17;
			for i = 1, 16 do
				v18 = fn13(42104472, v18, v18);
			end;
			local v19 = fn13(42104472, v18, v17);
			local tbl5 = { 1 };
			for i = 2, v15 do
				tbl5[i] = 0;
			end;
			local v20 = fn13(42104472, v19, tbl5);
			string.rep("ff", 202);
			local str7 = "0001" .. "ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff" .. "00" .. "3031300d060960864801650304020105000420" .. v13.sha256(arg3);
			for i = 1, v15 do
				local n4 = #str7 - (i - 1) * 4;
				if v20[i] ~= tonumber(str7:sub(n4 - 3, n4), 16) then
					return false;
				end;
			end;
			return true;
		end;
	end;
	return false;
end;
fn3(fn12);
v7.watch(v13.sha256);
v7.watch(fn11);
v7.watch(fn12);
v7.watchService(result2.GetServerTimeNow);
local v14, v15 = v7.begin(tbl2, {});
if not v14 then return fn9("Client integrity check failed (" .. tostring(v15) .. ")."); end;
local v16;
local fn13 = function()
	local v17 = _rawget(v4, "Key");
	if type(v17) ~= "string" or #v17 ~= 24 and #v17 ~= 32 or v17:find("[^A-Za-z0-9_-]") then
		return nil, "Set getgenv().Key to your whitelist key.";
	elseif not str:match("^https://[^/%s?#]+$") or str:find("@", 1, true) then
		return nil, "Whitelist HTTPS origin is invalid.";
	elseif not fn2(str3, 32) then
		return nil, "Loader build is not configured.";
	end;
	local v18 = tostring(game.GameId);
	if #v18 > 20 or not v18:match("^[1-9][0-9]*$") then
		return nil, "Game identity is unavailable.";
	end;
	local str7 = str2:match("^route:([a-z0-9][a-z0-9_-]*)$");
	if str7 then
		if #str7 > 64 then return nil, "Invalid script route."; end;
	elseif str2 ~= "game:" .. v18 then
		return nil, "Loader does not match this game.";
	else
		str7 = "";
	end;
	if _rawget(v4, "__BANANA_SCRIPT_ROUTE") ~= nil and _rawget(v4, "__BANANA_SCRIPT_ROUTE") ~= str7 then
		return nil, "Script route does not match this loader.";
	end;
	local v19 = result:GenerateGUID(false);
	if type(v19) ~= "string" then return nil, "Client nonce generation failed."; end;
	local v20 = v19:gsub("%-", ""):lower();
	if not fn2(v20, 32) then return nil, "Client nonce generation failed."; end;
	local str8 = str2 .. ":" .. str3;
	local v21 = result:JSONEncode({ nonce = v20, key = v17, version = str5, build = str8, gameId = v18, scriptRoute = str7 });
	if type(v21) ~= "string" or #v21 > 2048 then return nil, "Invalid whitelist request."; end;
	local tbl4 = {
		REQUEST_INVALID = "Invalid whitelist request.",
		VERSION_MISMATCH = "Loader version changed. Execute the latest loader.",
		HWID_HEADER_REQUIRED = "Executor fingerprint header is missing or conflicting.",
		SCRIPT_UPDATED = "Script updated. Execute the latest loader.",
		LICENSE_DENIED = "Whitelist key is invalid, expired or revoked.",
		HWID_MISMATCH = "Whitelist key is bound to another device.",
		NONCE_CONFLICT = "Request identity conflict. Execute the loader again.",
		RATE_LIMITED = "Too many requests. Wait before retrying.",
		WHITELIST_UNAVAILABLE = "Whitelist service is temporarily unavailable.",
	};
	local n4 = 1;
	local str9 = "Whitelist request timed out.";
	for i = 1, 3 do
		local v22 = v();
		if not fn(v22) or v22 < v2 or n <= v22 then
			return nil, str9;
		elseif _rawget(v10, str2) ~= tbl3 then
			return nil, "Loader request was superseded.";
		elseif v7.failure() then
			return nil, "Client integrity check failed (" .. tostring(v7.failure()) .. ").";
		end;
		local v23 = math.min(n, v22 + 12);
		local flag6 = false;
		local flag7 = false;
		local flag8 = false;
		local v24 = tbl2[n4];
		local v25;
		local thread = task.spawn(function()
			if not (flag7 or _rawget(v10, str2) ~= tbl3) then
				flag8, v25 = v7.request(v24, {
					Url = str .. "/hdp/v1/authorize",
					Method = "POST",
					Timeout = 12,
					Headers = { ["Content-Type"] = "application/json", ["Cache-Control"] = "no-store" },
					Body = v21,
				});
				flag6 = true;
			end;
		end);
		for i2 = 1, 241 do
			local v26 = v();
			if flag6 or not fn(v26) or v26 < v22 or v23 <= v26 then break; end;
			task.wait(0.05);
		end;
		local v26 = v();
		if not fn(v26) or v26 < v22 then return nil, "Invalid client clock."; end;
		n2 = n2 + v26 - v22;
		if v7.failure() then
			return nil, "Client integrity check failed (" .. tostring(v7.failure()) .. ").";
		end;
		local flag9 = false;
		if not flag6 or v26 >= v23 then
			flag7 = true;
			if thread and type(task.cancel) == "function" then
				pcall(task.cancel, thread);
			end;
			n4 = n4 % #tbl2 + 1;
			str9 = "Whitelist request timed out.";
			if i < 3 then
				flag9 = true;
			end;
		elseif flag8 and type(v25) == "table" then
			if _getmetatable(v25) ~= nil then return nil, "Invalid HTTP response object."; end;
			local v27 = tonumber(_rawget(v25, "StatusCode") or _rawget(v25, "status_code") or _rawget(v25, "Status"));
			local v28 = _rawget(v25, "Body") or _rawget(v25, "body");
			local flag10 = false;
			local result3;
			if type(v28) == "string" then
				result3 = nil;
				if #v28 <= 8192 then
					flag10, result3 = pcall(v8, v28);
					if flag10 and type(result3) == "table" then
						if _getmetatable(result3) ~= nil then
							return nil, "Invalid whitelist response object.";
						end;
						result3 = {
							success = _rawget(result3, "success"),
							code = _rawget(result3, "code"),
							audience = _rawget(result3, "audience"),
							nonce = _rawget(result3, "nonce"),
							version = _rawget(result3, "version"),
							build = _rawget(result3, "build"),
							gameId = _rawget(result3, "gameId"),
							scriptRoute = _rawget(result3, "scriptRoute"),
							issuedAt = _rawget(result3, "issuedAt"),
							expiresAt = _rawget(result3, "expiresAt"),
							signature = _rawget(result3, "signature"),
						};
					end;
				end;
			end;
			if v27 == 200 then
				if not flag10 or type(result3) ~= "table" or result3.success ~= true or result3.audience ~= str
					or result3.nonce ~= v20 or result3.version ~= str5 or result3.build ~= str8 or result3.gameId ~= v18
					or result3.scriptRoute ~= str7 or not fn(result3.issuedAt) or result3.issuedAt % 1 ~= 0 or result3.issuedAt <= 0
					or result3.issuedAt > 0x1FFFFFFFFFFF87 or not fn(result3.expiresAt) or result3.expiresAt % 1 ~= 0
					or result3.expiresAt <= result3.issuedAt or result3.issuedAt + 120 < result3.expiresAt
					or not fn2(result3.signature, 512)
				then
					return nil, "Invalid signed whitelist response.";
				end;
				local v29 = result2:GetServerTimeNow();
				if not fn(v29) or v29 <= 0 or v29 + 30 < result3.issuedAt or result3.expiresAt <= v29 then
					return nil, "Whitelist response expired or has an invalid timestamp.";
				end;
				local v30 = string.format("%.0f", result3.issuedAt);
				local v31 = table.concat({
					"banana-hdp-whitelist-grant-v1",
					str,
					v20,
					v17,
					"1.0",
					str8,
					v18,
					str7,
					v30,
					string.format("%.0f", result3.expiresAt),
				}, "|");
				local v32 = v();
				local v33 = result3.signature;
				local v34 = fn12(fn11(str4), v33, v31);
				n3 = v() - v32;
				if v34 ~= true then
					return nil, "Whitelist server signature is invalid.";
				end;
				local v35, v36 = v7.check();
				if not v35 then
					return nil, "Client integrity check failed (" .. tostring(v36 or v7.failure()) .. ").";
				end;
				local v37 = v();
				if not fn(v37) or v37 < v26 or n <= v37 or result3.expiresAt - result3.issuedAt <= v37 - v2 then
					return nil, "Whitelist response arrived too late.";
				end;
				v12 = str8;
				v16 = result3.expiresAt;
				flag5 = true;
				return true;
			end;
			str9 = flag10 and type(result3) == "table" and result3.success == false and type(result3.code) == "string" and tbl4[result3.code] or "Whitelist service returned HTTP " .. tostring(v27 or "unknown") .. ".";
			if v27 then
				if v27 ~= 408 and not (v27 >= 500 and v27 <= 599) then
					return nil, str9;
				elseif i < 3 then
					flag9 = true;
				end;
			else
				n4 = n4 % #tbl2 + 1;
				if i < 3 then
					flag9 = true;
				end;
			end;
		else
			n4 = n4 % #tbl2 + 1;
			str9 = "Whitelist network request failed.";
			if i < 3 then
				flag9 = true;
			end;
		end;
		if flag9 then
			task.wait(i);
		end;
	end;
	return nil, str9;
end;
fn3(fn13);
v7.watch(fn13);
local fn14 = function()
	if flag5 ~= true or v12 ~= str2 .. ":" .. str3 or _rawget(v4, "__BANANA_HDP_STATE") ~= v10 or _rawget(v10, str2) ~= tbl3 or not fn7() then
		return false;
	end;
	local ok2, result3 = pcall(result2.GetServerTimeNow, result2);
	local n4 = v() - v2;
	return ok2 and fn(result3) and result3 > 0 and result3 < v16 and fn(n4) and n4 >= 0 and n4 < 45;
end;
local fn15 = function()
	if fn14() ~= true then return fn9("Final whitelist check failed."); end;
	if tbl3.ready ~= true then
		tbl3.ready = true;
		print(str6 .. string.format("Whitelist success | Load time %.2fms", (v() - v2) * 1000));
	end;
	return true;
end;
fn3(fn15);
fn3(fn14);
local ok2, result3, result4 = pcall(fn13);
if not ok2 then return fn9("Whitelist client failed. Restart the executor and retry."); end;
if result3 == true then
	local v17, v18 = v7.finish();
	if not v17 then
		flag5 = false;
		return fn9("Client integrity check failed (" .. tostring(v18 or v7.failure()) .. ").");
	end;
end;
if result3 ~= true or fn14() ~= true then return fn9(result4); end;
fn4(tbl2);
if type(v13) == "table" then
	fn4(v13);
end;
fn4(v7);
v13 = nil;
v7 = nil;
tbl2 = nil;
if fn14() ~= true or fn15() ~= true then
	return false;
elseif type(v12) ~= "string" or v12 ~= "route:autobounty:a611d1de5ac042554546f3a1fff66aed" then
	return fn9("Script updated. Please execute the latest version.");
end;
v12 = nil;
repeat
	wait();
until game:IsLoaded() and game.Players.LocalPlayer;
if getgenv().LoadScript then return print("Double UI"); end;
getgenv().LoadScript = true;
local n4 = game.PlaceId == 0x5B0E61F51B91 and 0x5B0E61F51B91 or 0x1BC052F13;
getgenv().CheckPlaceId = n4;
local n5 = game.PlaceId == 0x108C7B1B7 and 0x108C7B1B7 or 0x47EEF8E0B979;
getgenv().CheckPlaceId2 = n5;
local n6 = game.PlaceId == 0xA4256A9D and 0xA4256A9D or 0x4D7FE6D9094B;
getgenv().CheckPlaceId3 = n6;
local uiStroke, textLabel, uiStroke2, textLabel2, screenGui, uiStroke3;
local uiStroke4, textLabel3, uiStroke5, textLabel4;
if getgenv().Setting then
	local localPlayer = game.Players.LocalPlayer;
	local str7 = getgenv().Setting.Team == "Pirate" and "Pirates" or "Marines";
	local commF = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_");
	local fn16 = function(arg, arg2, ...)
		for _, v17 in ipairs({ ... }) do
			arg2 = arg2 and arg2:FindFirstChild(v17);
		end;
		return arg2;
	end;
	local n7 = os.clock() + 3;
	local playerGui;
	repeat
		task.wait();
		playerGui = localPlayer:FindFirstChild("PlayerGui");
	until localPlayer.Team or n7 < os.clock() or fn16(9385862, playerGui, "Main (minimal)", "ChooseTeam", "Container", str7, "Frame", "TextButton") or fn16(9385862, playerGui, "Main", "ChooseTeam", "Container", str7, "Frame", "TextButton");
	while not localPlayer.Team do
		pcall(commF.InvokeServer, commF, "SetTeam", str7);
		local playerGui2 = localPlayer:FindFirstChild("PlayerGui");
		local v17 = fn16(9385862, playerGui2 and (playerGui2:FindFirstChild("Main (minimal)") or playerGui2:FindFirstChild("Main")), "ChooseTeam", "Container", str7, "Frame", "TextButton");
		if v17 and typeof(firesignal) == "function" and not localPlayer.Team then
			pcall(firesignal, v17.Activated);
		end;
		task.wait();
	end;
	repeat
		wait();
	until game:FindFirstChild("CoreGui");
	repeat
		wait();
	until not game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("LoadingScreen");
	repeat
		wait();
	until game:IsLoaded() and game.Players.LocalPlayer:FindFirstChild("DataLoaded");
	repeat
		wait();
	until game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main (minimal)") or game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main");
	repeat
		wait();
	until game.CoreGui;
	repeat
		wait();
	until game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid");
	screenGui = Instance.new("ScreenGui");
	nameHubLabel = Instance.new("TextLabel");
	uiStroke3 = Instance.new("UIStroke");
	uiStroke4 = Instance.new("UIStroke");
	textLabel3 = Instance.new("TextLabel");
	uiStroke5 = Instance.new("UIStroke");
	textLabel4 = Instance.new("TextLabel");
	uiStroke = Instance.new("UIStroke");
	textLabel = Instance.new("TextLabel");
	uiStroke2 = Instance.new("UIStroke");
	textLabel2 = Instance.new("TextLabel");
	local animation = Instance.new("Animation");
	if game.CoreGui:FindFirstChild("Banana Bounty UI") then
		game.CoreGui["Banana Bounty UI"]:Destroy();
	end;
	getgenv().SendMessage = function(arg)
		animation.AnimationId = "http://www.roblox.com/asset/?id=1bananauser" .. tostring(arg);
		if game.Players.LocalPlayer.Character then
			local humanoid = game.Players.LocalPlayer.Character:FindFirstChild("Humanoid");
			if humanoid then
				humanoid:LoadAnimation(animation):Play();
			end;
		end;
	end;
else
	getgenv().Setting = {
		Team = "Pirate",
		["Fast Auto Click"] = { Enable = false, ["Only Break Ken"] = false },
		["Double Damage"] = { Enable = false, ["Only Break Ken"] = false },
		["Method Click"] = {
			["Click Gun"] = false,
			["Click Melee"] = true,
			["Click Sword"] = false,
			["Click Fruit"] = false,
			LowHealth = 5000,
			["Delay Click"] = 0.3,
		},
		["Race V4"] = { Enable = true },
		Webhook = { Enabled = false, ["Url Webhook"] = "" },
		Misc = { AutoStoreFruit = true, AutoBuySurprise = true },
		SafeZone = { Enable = true, LowHealth = 4500, MaxHealth = 8000, ["Teleport Y"] = 1500 },
		["Method Use Skill"] = { ["Use Random"] = true, ["Use Number"] = false },
		["Use random skill if player target low health"] = { Enabled = true, ["Low Health"] = 4000 },
		["Use Portal Teleport"] = false,
		["Target Time"] = 20,
		["Aim Prediction"] = 0.5,
		["Hop High Bounty"] = false,
		["Select Region"] = {
			Enabled = false,
			Region = {
				Singapore = true,
				["United States"] = false,
				Netherlands = false,
				Germany = false,
				India = false,
				Australia = false,
			},
		},
		["Ignore Devil Fruit"] = { "Human-Human", "Portal-Portal" },
		["Dodge Skill Player"] = true,
		["Spam Dash"] = false,
		["Use Skill Fast"] = false,
		["Equip Weapon"] = {
			Enabled = false,
			Melee = { Enabled = false, ["Name Weapon"] = "" },
			Sword = { Enabled = false, ["Name Weapon"] = "" },
			Gun = { Enabled = false, ["Name Weapon"] = "" },
		},
		Weapons = {
			Melee = {
				Enable = true,
				Skills = {
					Z = { Enable = true, HoldTime = 0.3, Number = 2 },
					X = { Enable = true, HoldTime = 0.3, Number = 3 },
					C = { Enable = true, HoldTime = 0.3, Number = 5 },
				},
			},
			["Blox Fruit"] = {
				Enable = false,
				Skills = {
					Z = { Enable = true, HoldTime = 0.3, Number = 4 },
					X = { Enable = true, HoldTime = 0.3, Number = 6 },
					C = { Enable = true, HoldTime = 0.3, Number = 9 },
					V = { Enable = false, HoldTime = 0.3, Number = 0 },
					F = { Enable = true, HoldTime = 0.3, Number = 8 },
				},
			},
			Gun = {
				Enable = true,
				Skills = {
					Z = { Enable = true, HoldTime = 0.3, Number = 1 },
					X = { Enable = true, HoldTime = 0.3, Number = 7 },
				},
			},
			Sword = {
				Enable = false,
				Skills = {
					Z = { Enable = true, HoldTime = 1.5, Number = 0 },
					X = { Enable = true, HoldTime = 0.5, Number = 0 },
				},
			},
		},
	};
	local localPlayer = game.Players.LocalPlayer;
	local str7 = getgenv().Setting.Team == "Pirate" and "Pirates" or "Marines";
	local commF = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_");
	local fn16 = function(arg, arg2, ...)
		for _, v17 in ipairs({ ... }) do
			arg2 = arg2 and arg2:FindFirstChild(v17);
		end;
		return arg2;
	end;
	local n7 = os.clock() + 3;
	local playerGui;
	repeat
		task.wait();
		playerGui = localPlayer:FindFirstChild("PlayerGui");
	until localPlayer.Team or n7 < os.clock() or fn16(9385862, playerGui, "Main (minimal)", "ChooseTeam", "Container", str7, "Frame", "TextButton") or fn16(9385862, playerGui, "Main", "ChooseTeam", "Container", str7, "Frame", "TextButton");
	while not localPlayer.Team do
		pcall(commF.InvokeServer, commF, "SetTeam", str7);
		local playerGui2 = localPlayer:FindFirstChild("PlayerGui");
		local v17 = fn16(9385862, playerGui2 and (playerGui2:FindFirstChild("Main (minimal)") or playerGui2:FindFirstChild("Main")), "ChooseTeam", "Container", str7, "Frame", "TextButton");
		if v17 and typeof(firesignal) == "function" and not localPlayer.Team then
			pcall(firesignal, v17.Activated);
		end;
		task.wait();
	end;
	repeat
		wait();
	until game:FindFirstChild("CoreGui");
	repeat
		wait();
	until not game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("LoadingScreen");
	repeat
		wait();
	until game:IsLoaded() and game.Players.LocalPlayer:FindFirstChild("DataLoaded");
	repeat
		wait();
	until game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main (minimal)") or game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main");
	repeat
		wait();
	until game.CoreGui;
	repeat
		wait();
	until game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid");
	screenGui = Instance.new("ScreenGui");
	nameHubLabel = Instance.new("TextLabel");
	uiStroke3 = Instance.new("UIStroke");
	uiStroke4 = Instance.new("UIStroke");
	textLabel3 = Instance.new("TextLabel");
	uiStroke5 = Instance.new("UIStroke");
	textLabel4 = Instance.new("TextLabel");
	uiStroke = Instance.new("UIStroke");
	textLabel = Instance.new("TextLabel");
	uiStroke2 = Instance.new("UIStroke");
	textLabel2 = Instance.new("TextLabel");
	local animation = Instance.new("Animation");
	if game.CoreGui:FindFirstChild("Banana Bounty UI") then
		game.CoreGui["Banana Bounty UI"]:Destroy();
	end;
	getgenv().SendMessage = function(arg)
		animation.AnimationId = "http://www.roblox.com/asset/?id=1bananauser" .. tostring(arg);
		if game.Players.LocalPlayer.Character then
			local humanoid = game.Players.LocalPlayer.Character:FindFirstChild("Humanoid");
			if humanoid then
				humanoid:LoadAnimation(animation):Play();
			end;
		end;
	end;
end;
local tbl4 = {};
PlayerAdded = function(arg)
	if arg.Character and arg.Character:FindFirstChild("Humanoid") then
		arg.character.Humanoid.AnimationPlayed:Connect(function(arg2)
			local v17 = arg2.Animation.AnimationId;
			if string.match(v17, "bananauser") then
				local flag6 = false;
				local v18 = v17:gsub(".", function(arg3)
					if flag6 then return arg3; end;
					if arg3 == "=" then
						flag6 = true;
					end;
					return "";
				end):gsub("bananauser", ""):sub(2);
				if not (arg.Name == game.Players.LocalPlayer.Name or v18 ~= "ChuoiCon" or table.find(tbl4, arg.Name)) then
					table.insert(tbl4, arg.Name);
					SendMessage("ChuoiCon");
				end;
			end;
		end);
	end;
end;
for _, child in pairs(game.Players:GetChildren()) do
	if child.Name ~= game.Players.LocalPlayer.Name then
		PlayerAdded(child);
	end;
end;
game.Players.PlayerAdded:Connect(PlayerAdded);
for _, child in pairs(game.Players:GetChildren()) do
	if child.Name ~= game.Players.LocalPlayer.Name then
		PlayerAdded(child);
	end;
end;
SendMessage("ChuoiCon");
chuoicon = function()
	if #tbl4 <= 1 then return #tbl4 .. " Banana User"; end;
	return #tbl4 .. " Banana Users";
end;
screenGui.Name = "Banana Bounty UI";
screenGui.Parent = game:GetService("CoreGui");
screenGui.Enabled = true;
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
nameHubLabel.Name = "NameHub";
nameHubLabel.Parent = screenGui;
nameHubLabel.AnchorPoint = Vector2.new(0.5, 0.5);
nameHubLabel.Position = UDim2.new(0.5, 0, 0.3, 0);
nameHubLabel.Size = UDim2.new(1, 0, 0, 80);
nameHubLabel.BackgroundTransparency = 0.999;
nameHubLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
nameHubLabel.BorderColor3 = Color3.fromRGB(0, 0, 0);
nameHubLabel.BorderSizePixel = 0;
nameHubLabel.Font = Enum.Font.FredokaOne;
nameHubLabel.Text = "Banana Cat Hub";
nameHubLabel.TextColor3 = Color3.fromRGB(255, 206, 115);
nameHubLabel.TextSize = 50;
uiStroke3.Parent = nameHubLabel;
uiStroke3.Color = Color3.fromRGB(0, 0, 0);
uiStroke3.Thickness = 1;
local fn16 = function(arg)
	local v17 = tostring(arg);
	local n7 = #v17 % 3;
	if n7 == 0 then
		n7 = 3;
	end;
	local v18 = v17:sub(1, n7);
	for i = n7 + 1, #v17, 3 do
		v18 ..= "," .. v17:sub(i, i + 2);
	end;
	return v18;
end;
textLabel4.Name = "Bounty";
textLabel4.Parent = screenGui;
textLabel4.AnchorPoint = Vector2.new(0.5, 0.5);
textLabel4.Position = UDim2.new(0.5, 0, 0.5, 0);
textLabel4.Size = UDim2.new(0, 200, 0, 30);
textLabel4.BackgroundTransparency = 0.999;
textLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
textLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0);
textLabel4.BorderSizePixel = 0;
textLabel4.Font = Enum.Font.FredokaOne;
textLabel4.Text = "Bounty: " .. fn16(game:GetService("Players").LocalPlayer.leaderstats["Bounty/Honor"].Value);
textLabel4.TextColor3 = Color3.fromRGB(255, 255, 255);
textLabel4.TextSize = 20;
uiStroke5.Parent = textLabel4;
uiStroke5.Color = Color3.fromRGB(0, 0, 0);
uiStroke5.Thickness = 1;
textLabel.Name = "Time";
textLabel.Parent = screenGui;
textLabel.AnchorPoint = Vector2.new(0.5, 0.5);
textLabel.Position = UDim2.new(0.5, 0, 0.4, 0);
textLabel.Size = UDim2.new(0, 200, 0, 30);
textLabel.BackgroundTransparency = 0.999;
textLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
textLabel.BorderColor3 = Color3.fromRGB(0, 0, 0);
textLabel.BorderSizePixel = 0;
textLabel.Font = Enum.Font.FredokaOne;
textLabel.Text = "0:0:0";
textLabel.TextColor3 = Color3.fromRGB(255, 255, 255);
textLabel.TextSize = 20;
uiStroke.Parent = textLabel;
uiStroke.Color = Color3.fromRGB(0, 0, 0);
uiStroke.Thickness = 1;
textLabel2.Name = "Detect";
textLabel2.Parent = screenGui;
textLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
textLabel2.Position = UDim2.new(0.5, 0, 0.6, 0);
textLabel2.Size = UDim2.new(0, 200, 0, 30);
textLabel2.BackgroundTransparency = 0.999;
textLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
textLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0);
textLabel2.BorderSizePixel = 0;
textLabel2.Font = Enum.Font.FredokaOne;
textLabel2.Text = "Detected: " .. chuoicon();
textLabel2.TextColor3 = Color3.fromRGB(255, 255, 255);
textLabel2.TextSize = 20;
uiStroke2.Parent = textLabel2;
uiStroke2.Color = Color3.fromRGB(0, 0, 0);
uiStroke2.Thickness = 1;
textLabel3.Name = "status";
textLabel3.Parent = screenGui;
textLabel3.AnchorPoint = Vector2.new(0.5, 0.5);
textLabel3.Position = UDim2.new(0.51, 0, 0.7, 0);
textLabel3.Size = UDim2.new(0, 200, 0, 30);
textLabel3.BackgroundTransparency = 0.999;
textLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
textLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0);
textLabel3.BorderSizePixel = 0;
textLabel3.Font = Enum.Font.FredokaOne;
textLabel3.Text = "Status: Killing Player (Player Name)";
textLabel3.TextColor3 = Color3.fromRGB(255, 255, 255);
textLabel3.TextSize = 20;
uiStroke4.Parent = textLabel3;
uiStroke4.Color = Color3.fromRGB(0, 0, 0);
uiStroke4.Thickness = 1;
local blurEffect = Instance.new("BlurEffect");
blurEffect.Name = "Blur";
blurEffect.Parent = game.Lighting;
blurEffect.Size = 20;
blurEffect.Enabled = false;
spawn(function()
	while wait() do
		local distributedGameTime = game.Workspace.DistributedGameTime;
		local v17 = math.floor(distributedGameTime / 60 % 60);
		textLabel.Text = "Time : " .. math.floor(distributedGameTime / 3600) .. "h" .. v17 .. "m" .. math.floor(distributedGameTime % 60) .. "s";
		textLabel4.Text = "Bounty: " .. fn16(game:GetService("Players").LocalPlayer.leaderstats["Bounty/Honor"].Value);
		textLabel2.Text = "Detected: " .. chuoicon();
	end;
end);
local fn17 = function(arg)
	if not arg or arg == "" then
		screenGui.Enabled = false;
		blurEffect.Enabled = false;
	else
		screenGui.Enabled = true;
		blurEffect.Enabled = false;
		textLabel3.Text = "Status: Player Target ( " .. arg .. " ) ";
	end;
end;
local textButton = Instance.new("TextButton");
textButton.Name = "SkipPlayer";
textButton.Parent = game:GetService("Players").LocalPlayer.PlayerGui.Main;
textButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
textButton.Position = UDim2.new(0.45, 0, 0, 10);
textButton.Size = UDim2.new(0, 200, 0, 50);
textButton.Font = Enum.Font.SourceSans;
textButton.Text = "Skip Player";
textButton.TextColor3 = Color3.fromRGB(0, 0, 0);
textButton.TextScaled = true;
textButton.TextSize = 14;
textButton.TextWrapped = true;
textButton.MouseButton1Click:Connect(function()
	getgenv().SkipPlayer = true;
	wait(0.1);
	getgenv().SkipPlayer = false;
end);
platform = Instance.new("Part");
platform.Name = "WaterWalk";
platform.Size = Vector3.new(inf, 1, inf);
platform.Transparency = 1;
platform.Anchored = true;
platform.Parent = game.workspace;
spawn(function()
	while wait() do
		pcall(function()
			platform.CanCollide = true;
			local x = game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position.X;
			platform.Position = Vector3.new(x, game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position.Y * 0 - 5, game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position.Z);
		end);
	end;
end);
local localPlayer = game.Players.LocalPlayer;
local BodyMover = require(game:GetService("ReplicatedStorage").Util.BodyMover);
local v17 = getupvalues(BodyMover.new)[4].Create;
getupvalues(BodyMover.new)[4].Create = function(arg, arg2, arg3)
	arg3.Duration = 0;
	return v17(arg, arg2, arg3);
end;
StoreFruit = function(arg)
	for _, v18 in pairs(arg:GetChildren()) do
		if string.find(v18.Name, "Fruit") and not v18:FindFirstChild("Ignored") then
			local v19 = string.gsub(v18.Name, " Fruit", "");
			local str7 = v18:GetAttribute("OriginalName") or v19 .. "-" .. v19;
			game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("StoreFruit", str7, arg:FindFirstChild(v18.Name));
			Instance.new("IntValue", v18).Name = "Ignored";
		end;
	end;
end;
spawn(function()
	local flag6 = false;
	while task.wait(1) do
		pcall(function()
			local devConsoleMaster = game:GetService("CoreGui"):FindFirstChild("DevConsoleMaster");
			if devConsoleMaster then
				local filterCheckboxes = devConsoleMaster:FindFirstChild("FilterCheckboxes", true);
				if filterCheckboxes and devConsoleMaster.DevConsoleWindow.Visible then
					if not flag6 then
						flag6 = true;
						task.wait(0.5);
						for _, v18 in ipairs({ "Error", "Warning" }) do
							local v19 = filterCheckboxes[v18].Checkbox;
							if v19.BackgroundColor3.B > 0.9 then
								local n7 = v19.AbsolutePosition + v19.AbsoluteSize / 2 + game:GetService("GuiService"):GetGuiInset();
								game:GetService("VirtualInputManager"):SendMouseButtonEvent(n7.X, n7.Y, 0, true, game, 0);
								task.wait(0.05);
								game:GetService("VirtualInputManager"):SendMouseButtonEvent(n7.X, n7.Y, 0, false, game, 0);
								task.wait(0.3);
							end;
						end;
					end;
					return;
				end;
			end;
			flag6 = false;
		end);
	end;
end);
spawn(function()
	while task.wait(1) do
		pcall(function()
			if getgenv().Setting.Misc.AutoStoreFruit ~= false then
				StoreFruit(localPlayer.Backpack);
				StoreFruit(localPlayer.Character);
				local v18 = FindPath(localPlayer.PlayerGui, "SpinnerWindow");
				if v18 then
					local v19 = v18:FindFirstChild("CloseButton", true);
					if v19 and getconnections then
						for _, v20 in ipairs(getconnections(v19.MouseButton1Click)) do
							v20:Fire();
						end;
						for _, v20 in ipairs(getconnections(v19.Activated)) do
							v20:Fire();
						end;
					end;
				end;
			end;
		end);
	end;
end);
spawn(function()
	while task.wait(0.5) do
		pcall(function()
			if getgenv().Setting.Misc.AutoBuySurprise then
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1);
			end;
		end);
	end;
end);
local fn18 = function()
	local v18 = getrawmetatable(game);
	local v19 = v18.__namecall;
	local fn19 = function(arg)
		pcall(function()
			setreadonly(v18, false);
			v18.__namecall = arg;
			setreadonly(v18, true);
		end);
	end;
	local v20;
	getgenv().AimHookOn = function()
		fn19(v20);
	end;
	getgenv().AimHookOff = function()
		fn19(v19);
	end;
	game:GetService("Players").LocalPlayer.OnTeleport:Connect(function(arg)
		if arg == Enum.TeleportState.Failed then
			getgenv().AimHookOn();
		else
			getgenv().AimHookOff();
		end;
	end);
	game:GetService("TeleportService").TeleportInitFailed:Connect(getgenv().AimHookOn);
	setreadonly(v18, false);
	v20 = newcclosure(function(arg, ...)
		local tbl5 = { ... };
		if getnamecallmethod() == "FireServer" and arg.Name == "RemoteEvent" and getgenv().CFrameAimbot and getgenv().CanuseskillMacro
			and tostring(getgenv().CFrameAimbot.Position.X) ~= "nan"
		then
			if #tbl5 == 1 and typeof(tbl5[1]) == "Vector3" then
				tbl5[1] = getgenv().CFrameAimbot.Position;
			end;
			if #tbl5 == 1 and typeof(tbl5[1]) == "CFrame" then
				tbl5[1] = getgenv().CFrameAimbot;
			end;
		end;
		return v19(arg, unpack(tbl5));
	end);
	v18.__namecall = v20;
	setreadonly(v18, true);
end;
fn18(354199210);
getgenv().CountHit = 0;
local tbl5;
if game.PlaceId == getgenv().CheckPlaceId then
	tbl5 = {
		["Cake Land"] = CFrame.new(-2100.75439453125, 69.975990295410156, -12128.2734375),
		["Chocolate Land"] = CFrame.new(380.7391357421875, 126.5848388671875, -12726.15625),
		["Great Tree"] = CFrame.new(4346.9267578125, 565.80059814453125, -6167.05517578125),
		["Haunted Castle"] = CFrame.new(-9513.466796875, 142.09776306152344, 5528.83740234375),
		["Hydra Arena"] = CFrame.new(5022.86181640625, 161.93438720703125, -2007.593505859375),
		["Hydra Town"] = CFrame.new(5288.5595703125, 1005.3466796875, 393.76104736328125),
		["Ice Cream Land"] = CFrame.new(-916.083251953125, 56.243724822998047, -10858.40234375),
		["Peanut Land"] = CFrame.new(-2039.6019287109375, 9.6715364456176758, -9947.759765625),
		Port = CFrame.new(-340.89285278320312, 20.604091644287109, 5549.79638671875),
		["Sea Castle"] = CFrame.new(-5505.6455078125, 313.76193237304688, -2863.734619140625),
		["Tiki Outpost"] = CFrame.new(-16455.287109375, 527.746826171875, 436.10928344726562),
		["Turtle Center"] = CFrame.new(-12008.818359375, 332.08822631835938, -9180.6552734375),
		["Turtle Entrance"] = CFrame.new(-10163.791015625, 332.12762451171875, -8320.998046875),
		["Turtle Mansion"] = CFrame.new(-12539.9248046875, 332.98382568359375, -7817.61181640625),
		["Turtle Mountain"] = CFrame.new(-12856.5419921875, 844.731689453125, -10720.9912109375),
	};
else
	local tbl6;
	if game.PlaceId == getgenv().CheckPlaceId2 then
		tbl6 = {
			["Haunted Ship"] = CFrame.new(932.23645, 125.0392, 32876.9492, 0.392431974, 8.54620197e-08, 0.919781029, -5.87693485e-08, 1, -6.78411993e-08, -0.919781029, -2.74318754e-08, 0.392431974),
			["Dark Arena"] = CFrame.new(3948, 13.3314304, -3484.26294, 1, 0, 0, 0, 1, 0, 0, 0, 1),
			["Docks 2"] = CFrame.new(-14.2150011, 39.258812, 2702.38281, 0.977398276, -3.17273035e-08, 0.211406365, 8.55505178e-09, 1, 1.10524631e-07, -0.211406365, -1.06217989e-07, 0.977398276),
			Skull = CFrame.new(-2942.54736, 115.82724, -9994.38965, 0.697207928, 2.85805761e-08, -0.716868997, -1.12440874e-08, 1, 2.89329147e-08, 0.716868997, -1.21117196e-08, 0.697207928),
			Doghouse = CFrame.new(-1984, 125.47541, -82, -0.457485288, -7.76276678e-08, 0.889217198, -2.99653458e-08, 1, 7.18822832e-08, -0.889217198, 6.2393859e-09, -0.457485288),
			Lava = CFrame.new(-5286.77002, 7.06414938, -5621.10449, 0.416640848, -5.50371926e-09, 0.909071207, 5.47764181e-08, 1, -1.90506242e-08, -0.909071207, 5.77329331e-08, 0.416640848),
			Raid = CFrame.new(-6503, 249.513733, -4506.96045, 1, 0, 0, 0, 1, 0, 0, 0, 1),
			Snow = CFrame.new(1210.2467, 429.404022, -4667.70752, 0.998627245, -2.70312906e-13, -0.0523794815, 2.76586154e-13, 1, 1.12516977e-13, 0.0523794815, -1.2684996e-13, 0.998627245),
			Colosseum = CFrame.new(-1836, 44.2742538, 1628.93152, 1, 0, 0, 0, 1, 0, 0, 0, 1),
			Graveyard = CFrame.new(-5706.10693, 126.014069, -771.325684, -0.686501205, -6.81323487e-09, -0.727128625, 7.31952667e-08, 1, -7.84756224e-08, 0.727128625, -1.07095985e-07, -0.686501205),
			Lab = CFrame.new(-5525.88525, 321.11731, -5933.68848, 0.51520735, 3.36573471e-08, -0.857065558, 6.23328518e-08, 1, 7.67405623e-08, 0.857065558, -9.29606472e-08, 0.51520735),
			Mansion = CFrame.new(-490.597809, 337.689362, 583.699768, 0.999844968, 1.53724571e-08, -0.0176084712, -1.40418335e-08, 1, 7.56908918e-08, 0.0176084712, -7.54318989e-08, 0.999844968),
			["Docks 4"] = CFrame.new(-5798.11182, 1.29684877, -5009.55566, -0.99995327, -1.18751284e-08, 0.00966795254, -1.16358878e-08, 1, 2.48020147e-08, -0.00966795254, 2.46883616e-08, -0.99995327),
			Remote = CFrame.new(4761.58984, 8.44206429, 2915.11182, -0.681973696, 1.50954182e-08, 0.731376648, 1.50955266e-08, 1, -6.56387655e-09, -0.731376648, 6.56412436e-09, -0.681973696),
			["Docks 1"] = CFrame.new(-923, 9.34216881, 1803.43799, 1, 0, 0, 0, 1, 0, 0, 0, 1),
			["Winter Castle"] = CFrame.new(5535.0376, 48.5796394, -6375.84961, 0.866007268, 0, 0.500031412, 0, 1, 0, -0.500031412, 0, 0.866007268),
			Cafe = CFrame.new(-386.327789, 73.0021667, 344.19931, 0.938858271, 1.26722133e-09, 0.344303817, 2.56867807e-08, 1, -7.37240384e-08, -0.344303817, 7.80604807e-08, 0.938858271),
			["Docks 3"] = CFrame.new(-1944, 7.49129057, -2609.80005, 1, 0, 0, 0, 1, 0, 0, 0, 1),
		};
	else
		tbl6 = {
			Jungle = CFrame.new(-1352.59045, 122.948624, -113.580696, 0.702358246, 7.81479841e-08, 0.711823642, 2.63265312e-11, 1, -1.09811573e-07, -0.711823642, 7.71457991e-08, 0.702358246),
			["Pirate Village"] = CFrame.new(-800.602356, 25.2119846, 4110.64111, 0.775123894, 7.56810081e-08, -0.631809294, -1.84923685e-08, 1, 9.70975478e-08, 0.631809294, -6.35789803e-08, 0.775123894),
			Underwater = CFrame.new(61158.2695, 18.852869, 1369.70386, -0.329906553, 1.23319921e-07, -0.944013596, 5.6667556e-08, 1, 1.10829887e-07, 0.944013596, -1.69314376e-08, -0.329906553),
			["Starter Marine"] = CFrame.new(-3105.05518, 209.193359, 2105.82422, -0.90629667, 0, 0.422642112, 0, 1, 0, -0.422642112, 0, -0.90629667),
			Desert = CFrame.new(1326.20837, 89.4871674, 4508.68311, -0.974366426, 0, 0.224966913, 0, 1, 0, -0.224966913, 0, -0.974366426),
			Fountain = CFrame.new(5424.72217, 429.33963, 4410.63721, -0.955808461, 5.38998901e-10, -0.293990165, -4.93329717e-11, 1, 1.99378025e-09, 0.293990165, 1.92017535e-09, -0.955808461),
			Colosseum = CFrame.new(-2149.76074, 134.975784, -3016.86011, -0.80760783, -6.95007074e-08, 0.589719892, -8.26718534e-08, 1, 4.63656447e-09, -0.589719892, -4.50087114e-08, -0.80760783),
			["Middle Town"] = CFrame.new(-712.195251, 9.13201523, 1572.94275, 0.241209447, -2.90473405e-08, 0.970473051, -4.48215687e-09, 1, 3.10451469e-08, -0.970473051, -1.18381953e-08, 0.241209447),
			["Upper Sky"] = CFrame.new(-7936.91943, 5787.26318, -1984.05786, 0.767829299, -3.02630077e-09, -0.640654504, 5.54100232e-08, 1, 6.16855687e-08, 0.640654504, -8.28626696e-08, 0.767829299),
			Sky = CFrame.new(-4816.1626, 717.642273, -2654.36304, -0.890268147, -3.26300409e-08, 0.455436736, -5.39368266e-08, 1, -3.37877886e-08, -0.455436736, -5.46450032e-08, -0.890268147),
			["Starter Island"] = CFrame.new(1034.49548, 105.151573, 1270.51453, 0.976714075, 3.61518548e-09, 0.214545056, 6.83312695e-09, 1, -4.79582098e-08, -0.214545056, 4.83074736e-08, 0.976714075),
			Volcano = CFrame.new(-5524.93506, 61.8017693, 8586.77734, -0.850973129, -3.50060319e-08, 0.525209248, -6.43334133e-08, 1, -3.75849751e-08, -0.525209248, -6.5772312e-08, -0.850973129),
			Prison = CFrame.new(5277.41699, 161.795837, 852.167297, -0.735795438, -2.21320509e-08, -0.677203894, -6.60348265e-09, 1, -2.55067043e-08, 0.677203894, -1.42958125e-08, -0.735795438),
			["Marine Fortress"] = CFrame.new(-5195.10205, 279.622986, 4385.65527, -0.173624292, 1.37113332e-09, 0.984811962, -4.14401624e-09, 1, -2.12287765e-09, -0.984811962, -4.44965975e-09, -0.173624292),
			Snow = CFrame.new(1408.40247, 37.3303413, -1324.09668, 0.173624352, 0, -0.984811962, 0, 1, 0, 0.984811962, 0, 0.173624352),
		};
	end;
	tbl5 = tbl6;
end;
skillCPortal = function()
	local character = localPlayer.Character;
	if not character then return false; end;
	local portalPortal = character:FindFirstChild("Portal-Portal");
	if not portalPortal then
		portalPortal = localPlayer.Backpack:FindFirstChild("Portal-Portal");
		if not portalPortal then return false; end;
	end;
	if portalPortal.Parent ~= character then
		character:FindFirstChildOfClass("Humanoid"):EquipTool(portalPortal);
	end;
	local n7 = os.clock() + 1.5;
	while not ToolSkillList("Portal-Portal") and os.clock() < n7 do
		task.wait(0.05);
	end;
	return Checkcdskill("Portal-Portal", "C") ~= nil;
end;
PortalTo = function(arg)
	EntranceInFlight = true;
	pcall(function()
		local gateway = localPlayer.PlayerGui.Main:FindFirstChild("Gateway");
		for i = 1, 3 do
			if gateway then
				if gateway.Visible then break; end;
				game:GetService("VirtualInputManager"):SendKeyEvent(true, "C", false, game);
				task.wait(0.06);
				game:GetService("VirtualInputManager"):SendKeyEvent(false, "C", false, game);
				local n7 = os.clock() + 1.2;
				repeat
					task.wait(0.1);
				until gateway.Visible or os.clock() > n7;
				continue;
			end;
			return;
		end;
		if gateway and gateway.Visible then
			local exit = FindPath(gateway, "MainContent", "ScrollingFrame", tostring(arg));
			local _ipairs = ipairs;
			local v18 = getconnections or get_signal_cons;
			if not exit or not exit:IsA("GuiButton") then
				exit = gateway.Header.Exit;
			end;
			for _, v19 in _ipairs(v18(exit.MouseButton1Click)) do
				pcall(v19.Function);
			end;
			local n7 = os.clock() + 5;
			repeat
				task.wait(0.2);
			until (tbl5[arg].Position - localPlayer.Character.HumanoidRootPart.Position).Magnitude < 500 or os.clock() > n7;
		end;
	end);
	EntranceInFlight = false;
end;
spawn(function()
	local tbl6 = {};
	if game.PlaceId == getgenv().CheckPlaceId3 then
		tbl6 = {
			result2.Map.SkyArea1.PathwayTemple.Entrance,
			result2.Map.TeleportSpawn.Entrance,
			result2.Map.TeleportSpawn.Exit,
			result2.Map.SkyArea2.PathwayHouse.Exit,
		};
	elseif game.PlaceId == getgenv().CheckPlaceId2 then
		tbl6 = {
			result2.Map.Dressrosa.FlamingoExit,
			result2.Map.Dressrosa.FlamingoEntrance,
			result2.Map.GhostShip.Teleport,
			result2.Map.GhostShipInterior.Teleport,
		};
	end;
	repeat
		task.wait();
	until tbl6[1];
	for _, v18 in next, tbl6, nil do
		for k, v19 in pairs(getconnections(v18.Touched)) do
			print(k, v19);
			v19:Disable();
		end;
	end;
end);
getgenv().IsPlayerDead = function()
	if not localPlayer.Character or not localPlayer.Character:FindFirstChild("Humanoid") or localPlayer.Character.Humanoid.Health == 0 then
		return true;
	end;
end;
poscheckspawn = function(arg)
	dist = 15000;
	local children, v18 = game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren();
	local v19;
	for _, v20 in next, children, v18 do
		if v20:IsA("Model") and v20:FindFirstChild("Part") then
			local v21 = (v20.Part.Position - arg).magnitude;
			if v21 < dist then
				dist = v21;
				v19 = v20;
			end;
		end;
	end;
	return v19;
end;
TweenSpeed = function()
	local attribute = localPlayer.Character:GetAttribute("SpeedMultiplier");
	if not (attribute and attribute > 1) then return 190; end;
	return 330;
end;
FindPath = function(arg, ...)
	for _, v18 in ipairs({ ... }) do
		arg = arg and arg:FindFirstChild(v18);
	end;
	return arg;
end;
TouchPortalPart = function(arg, arg2)
	if arg2 then
		pcall(function()
			if typeof(firetouchinterest) == "function" then
				firetouchinterest(arg, arg2, 0);
				firetouchinterest(arg, arg2, 1);
			end;
		end);
		pcall(function()
			if typeof(firesignal) == "function" then
				firesignal(arg2.Touched, arg);
			end;
		end);
		pcall(function()
			if typeof(getconnections) == "function" then
				for _, v18 in ipairs(getconnections(arg2.Touched)) do
					if v18.Function then
						v18.Function(arg);
					else
						v18:Fire(arg);
					end;
				end;
			end;
		end);
	end;
end;
HandlePortalBoundary = function(arg, arg2)
	local v18 = arg.Position;
	local map = workspace:FindFirstChild("Map");
	if not map then return false; end;
	local cframe, entrance, vector;
	if game.PlaceId == getgenv().CheckPlaceId3 then
		local flag6 = arg2.X > 50000 and arg2.X < 70000;
		local flag7 = v18.X > 50000;
		if flag7 then
			if flag6 == (v18.X < 70000) then return false; end;
		elseif flag6 == flag7 then
			return false;
		end;
		local teleportSpawn = map:FindFirstChild("TeleportSpawn");
		if flag6 then
			cframe = CFrame.new(4050.31, 5, -1814.12);
			entrance = teleportSpawn and teleportSpawn:FindFirstChild("Entrance");
			vector = Vector3.new(61163.8515625, 11.75, 1819.780029296875);
		elseif v18.Y > 300 and v18.X > 61500 then
			cframe = CFrame.new(61726.28, 528, -1559.27);
			entrance = FindPath(map, "Fishmen", "FishmanCavern", "Entrance");
			vector = nil;
		else
			cframe = CFrame.new(61170.05, 5, 1952.83);
			entrance = teleportSpawn and teleportSpawn:FindFirstChild("Exit");
			vector = Vector3.new(3864.679931640625, 6.7399997711181641, -1926.2099609375);
		end;
	else
		if game.PlaceId ~= getgenv().CheckPlaceId2 then return false; end;
		local flag6 = arg2.Z > 25000 and arg2.X > -2000 and arg2.X < 3000;
		local flag7 = v18.Z > 25000 and v18.X > -2000;
		if flag7 then
			if flag6 == (v18.X < 3000) then return false; end;
		elseif flag6 == flag7 then
			return false;
		end;
		if flag6 then
			cframe = CFrame.new(-6496.89, 89.03, -116.51);
			entrance = FindPath(map, "GhostShip", "Teleport");
			vector = Vector3.new(923.21002197265625, 126.97000122070312, 32852.828125);
		else
			cframe = CFrame.new(920.48, 154.9, 32838.96);
			entrance = FindPath(map, "GhostShipInterior", "Teleport");
			vector = Vector3.new(-6508.5498046875, 89.029998779296875, -132.83999633789062);
		end;
	end;
	if (v18 - cframe.Position).Magnitude > 25 then
		toTarget(v18, cframe.Position, cframe);
		return true;
	end;
	EntranceInFlight = true;
	if getgenv().Tween then
		getgenv().Tween:Pause();
		getgenv().Tween:Cancel();
	end;
	TouchPortalPart(arg, entrance);
	if vector then
		pcall(function()
			game.ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", vector);
		end);
	end;
	task.wait(1.5);
	EntranceInFlight = false;
	return true;
end;
HandleSubmergedBoundary = function(arg, arg2)
	local flag6 = game.PlaceId == getgenv().CheckPlaceId and FindPath(workspace, "_WorldOrigin", "Locations", "Submerged Island");
	if not flag6 then return false; end;
	local v18 = flag6:FindFirstChild("Mesh");
	if not (flag6:IsA("BasePart") and v18 and v18:IsA("DataModelMesh")) then return false; end;
	local n7 = v18.Scale.X / 2 + 8;
	local flag7 = (arg2 - flag6.Position).Magnitude <= n7;
	if flag7 == ((arg.Position - flag6.Position).Magnitude <= n7) then return false; end;
	local cframe = flag7 and CFrame.new(-16269.4082, 23.9799957, 1371.66235, -0.999388933, 0, -0.0349550731, 0, 1, 0, 0.0349550731, 0, -0.999388933) or CFrame.new(11427.9189, -2156.36401, 9726.24023, -0.929097056, -7.17796156e-34, 0.369835705, -7.17796156e-34, 1, 1.37611875e-34, -0.369835705, -1.37611875e-34, -0.929097056);
	if (cframe.Position - arg.Position).Magnitude >= 8 then
		toTarget(arg.Position, cframe.Position, cframe);
	else
		EntranceInFlight = true;
		if getgenv().Tween then
			getgenv().Tween:Pause();
			getgenv().Tween:Cancel();
		end;
		pcall(function()
			local net = game.ReplicatedStorage.Modules.Net;
			if flag7 then
				net:FindFirstChild("RF/SubmarineWorkerSpeak"):InvokeServer("TravelToSubmergedIsland");
				game.ReplicatedStorage.Remotes.CommF_:InvokeServer("SetLastSpawnPoint", "SubmergedIsland");
			else
				local str7 = "RF/SubmarineTransportation";
				net:FindFirstChild(str7):InvokeServer("GetAvailableLocations");
				net:FindFirstChild(str7):InvokeServer("InitiateTeleport", "Tiki Outpost");
			end;
		end);
		EntranceInFlight = false;
	end;
	return true;
end;
PlayMove = function(arg)
	local humanoidRootPart = localPlayer.Character.HumanoidRootPart;
	local v18 = getgenv().Tween;
	local tbl6;
	if v18 then
		if v18.Alive then
			if v18.Root ~= humanoidRootPart then
				v18.Alive = false;
			else
				if os.clock() - v18.LastStep < 0.5 then
					v18.Target = arg;
					return v18;
				end;
				v18.Alive = false;
				tbl6 = {
					Target = arg,
					Root = humanoidRootPart,
					Alive = true,
					LastStep = os.clock(),
					Pause = function(arg2)
						arg2.Alive = false;
					end,
				};
				tbl6.Cancel = tbl6.Pause;
				getgenv().Tween = tbl6;
				task.spawn(function()
					pcall(function()
						local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid");
						while tbl6.Alive do
							local result5 = game:GetService("RunService").Heartbeat:Wait();
							tbl6.LastStep = os.clock();
							if humanoidRootPart.Parent ~= localPlayer.Character or not humanoid or humanoid.Health <= 0 or humanoidRootPart.Anchored then
								break;
							end;
							local v19 = (tbl6.Target.Position - humanoidRootPart.Position).Magnitude;
							local n7 = TweenSpeed() * result5;
							if v19 <= n7 then
								humanoidRootPart.CFrame = tbl6.Target;
								break;
							end;
							humanoidRootPart.CFrame = humanoidRootPart.CFrame:Lerp(tbl6.Target, n7 / v19);
						end;
					end);
					tbl6.Alive = false;
					if getgenv().Tween == tbl6 then
						getgenv().Tween = nil;
					end;
				end);
				return tbl6;
			end;
		else
			v18.Alive = false;
			tbl6 = {
				Target = arg,
				Root = humanoidRootPart,
				Alive = true,
				LastStep = os.clock(),
				Pause = function(arg2)
					arg2.Alive = false;
				end,
			};
			tbl6.Cancel = tbl6.Pause;
			getgenv().Tween = tbl6;
			task.spawn(function()
				pcall(function()
					local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid");
					while tbl6.Alive do
						local result5 = game:GetService("RunService").Heartbeat:Wait();
						tbl6.LastStep = os.clock();
						if humanoidRootPart.Parent ~= localPlayer.Character or not humanoid or humanoid.Health <= 0 or humanoidRootPart.Anchored then
							break;
						end;
						local v19 = (tbl6.Target.Position - humanoidRootPart.Position).Magnitude;
						local n7 = TweenSpeed() * result5;
						if v19 <= n7 then
							humanoidRootPart.CFrame = tbl6.Target;
							break;
						end;
						humanoidRootPart.CFrame = humanoidRootPart.CFrame:Lerp(tbl6.Target, n7 / v19);
					end;
				end);
				tbl6.Alive = false;
				if getgenv().Tween == tbl6 then
					getgenv().Tween = nil;
				end;
			end);
			return tbl6;
		end;
	end;
	tbl6 = {
		Target = arg,
		Root = humanoidRootPart,
		Alive = true,
		LastStep = os.clock(),
		Pause = function(arg2)
			arg2.Alive = false;
		end,
	};
	tbl6.Cancel = tbl6.Pause;
	getgenv().Tween = tbl6;
	task.spawn(function()
		pcall(function()
			local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid");
			while tbl6.Alive do
				local result5 = game:GetService("RunService").Heartbeat:Wait();
				tbl6.LastStep = os.clock();
				if humanoidRootPart.Parent ~= localPlayer.Character or not humanoid or humanoid.Health <= 0 or humanoidRootPart.Anchored then
					break;
				end;
				local v19 = (tbl6.Target.Position - humanoidRootPart.Position).Magnitude;
				local n7 = TweenSpeed() * result5;
				if v19 <= n7 then
					humanoidRootPart.CFrame = tbl6.Target;
					break;
				end;
				humanoidRootPart.CFrame = humanoidRootPart.CFrame:Lerp(tbl6.Target, n7 / v19);
			end;
		end);
		tbl6.Alive = false;
		if getgenv().Tween == tbl6 then
			getgenv().Tween = nil;
		end;
	end);
	return tbl6;
end;
toTarget = function(arg, arg2, arg3)
	if EntranceInFlight or getgenv().IsPlayerDead() or not localPlayer.Character:FindFirstChild("HumanoidRootPart") then
		return;
	end;
	local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid");
	if humanoid and humanoid.Sit then
		if getgenv().Tween then
			getgenv().Tween:Pause();
			getgenv().Tween:Cancel();
		end;
		task.wait(0.1);
		getgenv().noclip = false;
		game:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, game);
		task.wait();
		game:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, game);
		task.wait(0.1);
		if localPlayer.Character.HumanoidRootPart:FindFirstChild("EffectsSY") then
			localPlayer.Character.HumanoidRootPart.EffectsSY:Destroy();
		end;
		humanoid.Jump = true;
		task.wait(0.1);
		localPlayer.Character.HumanoidRootPart.CFrame = localPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 10, 0);
		return;
	end;
	TweenInfo.new((arg2 - arg).Magnitude / 150, Enum.EasingStyle.Quad);
	if game.PlaceId == getgenv().CheckPlaceId
		and (arg2 - Vector3.new(28609.392578125, 14896.533203125, 106.42165374755859)).Magnitude > 3000
		and (Vector3.new(28609.392578125, 14896.533203125, 106.42165374755859) - localPlayer.Character.HumanoidRootPart.Position).Magnitude <= 3000
	then
		getgenv().noclip = true;
		PlayMove(CFrame.new(28609.392578125, 14896.533203125, 106.42165374755859));
		if (Vector3.new(28609.392578125, 14896.533203125, 106.42165374755859) - localPlayer.Character.HumanoidRootPart.Position).Magnitude >= 8 then
			game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Check");
			game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "TeleportBack");
			if getgenv().Tween then
				getgenv().Tween:Pause();
				getgenv().Tween:Cancel();
			end;
		end;
	elseif not HandleSubmergedBoundary(localPlayer.Character.HumanoidRootPart, arg2) then
		if tbl5 and getgenv().Setting["Use Portal Teleport"] and game.Players.LocalPlayer.Data.DevilFruit.Value == "Portal-Portal" then
			local portalPortal = game.Players.LocalPlayer.Character:FindFirstChild("Portal-Portal") or game.Players.LocalPlayer.Backpack:FindFirstChild("Portal-Portal");
			local v18;
			for k, v19 in pairs(tbl5) do
				if (arg2 - v19.Position).Magnitude <= 3000 and (arg2 - localPlayer.Character.HumanoidRootPart.Position).Magnitude >= 3000
				then
					v18 = k;
					break;
				end;
			end;
			if v18 and portalPortal and portalPortal.Level.Value >= 200 and skillCPortal() then
				getgenv().noclip = true;
				if getgenv().Tween then
					getgenv().Tween:Pause();
					getgenv().Tween:Cancel();
				end;
				PortalTo(v18);
				return;
			end;
		end;
		if not HandlePortalBoundary(localPlayer.Character.HumanoidRootPart, arg2) then
			if game.PlaceId == getgenv().CheckPlaceId and FindPath(workspace, "Map", "CakeLoaf", "BigMirror", "Main")
				and (Vector3.new(-1990.672607421875, 4532.9755859375, -14973.6748046875) - arg2).Magnitude <= 1000
				and (Vector3.new(-1990.672607421875, 4532.9755859375, -14973.6748046875) - localPlayer.Character.HumanoidRootPart.Position).Magnitude > 1000
			then
				getgenv().noclip = true;
				PlayMove(workspace.Map.CakeLoaf.BigMirror.Main.CFrame);
			elseif game.Players.LocalPlayer.Character:FindFirstChild("Humanoid") and localPlayer.Character.Humanoid.Health > 0 then
				if (Vector3.new(0, localPlayer.Character:FindFirstChild("HumanoidRootPart").Position.Y, 0) - Vector3.new(0, -60, 0)).Magnitude <= 60 then
					localPlayer.Character.HumanoidRootPart.CFrame = localPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 20, 0);
				end;
				PlayMove(arg3);
				getgenv().noclip = true;
			end;
		end;
	end;
end;
CreateTweenFloat = function()
	if not localPlayer.Character.HumanoidRootPart:FindFirstChild("EffectsSY") then
		local bodyVelocity = Instance.new("BodyVelocity");
		bodyVelocity.Parent = localPlayer.Character.HumanoidRootPart;
		bodyVelocity.Name = "EffectsSY";
		bodyVelocity.MaxForce = Vector3.new(0, 100000, 0);
		bodyVelocity.Velocity = Vector3.new(0, 0, 0);
	end;
end;
local localPlayer2 = game:GetService("Players").LocalPlayer;
spawn(function()
	game:GetService("RunService").RenderStepped:Connect(function()
		if getgenv().noclip and localPlayer2.Character:FindFirstChild("HumanoidRootPart") and localPlayer2.Character:FindFirstChild("Humanoid") then
			local descendants, v18 = localPlayer2.Character:GetDescendants();
			for _, v19 in next, descendants, v18 do
				if not v19:IsA("Part") and not v19:IsA("MeshPart") then continue; end;
				if v19.CanCollide then
					v19.CanCollide = false;
				end;
			end;
		end;
	end);
end);
spawn(function()
	game:GetService("RunService").RenderStepped:connect(function()
		if getgenv().noclip and localPlayer.Character:FindFirstChild("Humanoid") and localPlayer.Character.Humanoid.Health ~= 0 then
			spawn(function()
				CreateTweenFloat();
			end);
		end;
	end);
end);
checkattackplayuer = function(arg)
	for _, descendant in pairs(game.Players.LocalPlayer.PlayerGui.Notifications:GetDescendants()) do
		if descendant:IsA("TextLabel") and string.find(descendant.Text, "attack") then
			if descendant:FindFirstChild(arg.Name) then continue; end;
			local textBox = Instance.new("TextBox");
			textBox.Parent = descendant.Parent;
			textBox.Name = arg.Name;
			descendant:Destroy();
			return true;
		end;
	end;
end;
getgenv().numberMacro = 1;
ToolSkillCache = { Lists = {} };
ToolSkillList = function(arg)
	local character = localPlayer.Character;
	if ToolSkillCache.Character ~= character then
		ToolSkillCache = { Character = character, Lists = {} };
	end;
	local v18 = FindPath(game:GetService("ReplicatedStorage"), "Controllers", "ToolSkills");
	if v18 then
		local v19 = RequireGame(v18);
		if v19 then
			local v20 = v19._build;
			if v20 and v20.Binding and v20.Tool and v20.Tool.Parent == character then
				ToolSkillCache.Lists[v20.Tool.Name] = v20.Binding.Skills;
			end;
		end;
	end;
	return arg and ToolSkillCache.Lists[arg];
end;
Checkcdskill = function(arg, arg2)
	for _, v18 in ipairs(ToolSkillList(arg) or {}) do
		if v18.Key ~= arg2 then continue; end;
		return not v18.IsLocked and (not v18.ReadCooldown or v18.ReadCooldown() <= 0) and arg2 or nil;
	end;
end;
NameWeapon = function(arg)
	local children, v18 = game.Players.LocalPlayer.Backpack:GetChildren();
	local v19;
	for _, v20 in next, children, v18 do
		if v20:IsA("Tool") and v20.ToolTip == arg then
			v19 = v20.Name;
		end;
	end;
	local children2, v20 = game.Players.LocalPlayer.Character:GetChildren();
	for _, v21 in next, children2, v20 do
		if v21:IsA("Tool") and v21.ToolTip == arg then
			v19 = v21.Name;
		end;
	end;
	return v19;
end;
equipwp = function(arg)
	if arg and NameWeapon(arg) then
		local character = game.Players.LocalPlayer.Character;
		if not (character:FindFirstChild(NameWeapon(arg)) or character.Humanoid.Sit) then
			game.Players.LocalPlayer.Character.Humanoid:EquipTool(game.Players.LocalPlayer.Backpack:FindFirstChild(NameWeapon(arg)));
		end;
	end;
end;
checkskill = function(arg, arg2)
	return Checkcdskill(NameWeapon(arg2), arg);
end;
LoadToolSkills = function(arg, arg2)
	equipwp(arg);
	local v18 = os.clock();
	while not ToolSkillList(arg2) and os.clock() - v18 < 1 do
		task.wait();
	end;
end;
getSkill = function()
	local v18 = math.huge;
	local v19, v20, v21;
	for k, v22 in next, Setting.Weapons, nil do
		local v23 = v22.Enable and NameWeapon(k);
		for k2, v24 in next, v23 and v22.Skills or {}, nil do
			if v24.Enable and v24.Number == numberMacro then
				if ToolSkillList(v23) then
					if Checkcdskill(v23, k2) then
						v18 = v24.Number;
						v20 = v24.HoldTime;
						v19 = k;
						v21 = k2;
					end;
				else
					LoadToolSkills(k, v23);
				end;
			end;
		end;
	end;
	return v18, v19, v20, v21;
end;
getgenv().getHighestNumber = function()
	local n7 = 0;
	for _, v18 in next, Setting.Weapons, nil do
		if v18.Enable then
			for _, v19 in next, v18.Skills, nil do
				if v19.Enable and n7 < v19.Number then
					n7 = v19.Number;
				end;
			end;
		end;
	end;
	return n7;
end;
ModuleCache = {};
RequireGame = function(arg)
	if ModuleCache[arg] then return ModuleCache[arg]; end;
	local flag6 = typeof(getthreadidentity) == "function" and typeof(setthreadidentity) == "function";
	local flag7;
	if flag6 then
		flag7 = getthreadidentity();
		pcall(setthreadidentity, 2);
	else
		flag7 = false;
	end;
	local ok3, result5 = pcall(require, arg);
	if flag6 then
		pcall(setthreadidentity, flag7);
	end;
	ModuleCache[arg] = ok3 and result5 or nil;
	return ModuleCache[arg];
end;
GetInventory = function()
	local tbl6 = {};
	local v18 = RequireGame(game:GetService("ReplicatedStorage"):WaitForChild("ItemReplicationService"));
	local v19 = RequireGame(game:GetService("ReplicatedStorage"):WaitForChild("ItemConfig"));
	for _, v20 in v18:GetItems(v18.KEYS.QUANTITY) do
		local ok3, result5 = pcall(function()
			return v19.match(v20.ItemId):unwrap();
		end);
		if v20.Value and v20.Value > 0 and ok3 and result5 and result5.Display then
			local n7 = #tbl6 + 1;
			local tbl7 = {};
			if not result5.Index then
				tbl7.Name = result5.Display.Name;
				tbl7.Type = result5.Display.Category;
				tbl6[n7] = tbl7;
				continue;
			end;
			tbl7.Name = result5.Index.StorageKey or result5.Display.Name;
			tbl7.Type = result5.Display.Category;
			tbl6[n7] = tbl7;
		end;
	end;
	return tbl6;
end;
spawn(function()
	local tbl6 = {};
	local tbl7 = { Melee = "Click Melee", Sword = "Click Sword", Gun = "Click Gun" };
	local tbl8 = { Melee = "Fighting Style", Sword = "Sword", Gun = "Gun" };
	while wait(1) do
		pcall(function()
			if getgenv().IsPlayerDead() then return; end;
			local tbl9 = getgenv().Setting["Equip Weapon"] or {};
			for k, v18 in pairs(tbl7) do
				local v19 = (getgenv().Setting.Weapons[k] or {}).Enable or getgenv().Setting["Method Click"][v18];
				local flag6 = tbl9.Enabled and tbl9[k] and tbl9[k].Enabled and tbl9[k]["Name Weapon"] ~= "" and tbl9[k]["Name Weapon"];
				local v20 = NameWeapon(k);
				if v19 and os.clock() >= (tbl6[k] or 0) then
					if flag6 then
						if v20 == flag6 then continue; end;
					elseif v20 then
						continue;
					end;
					tbl6[k] = os.clock() + 5;
					for _, v21 in ipairs(not flag6 and GetInventory() or {}) do
						if v21.Type == tbl8[k] then
							flag6 = v21.Name;
							break;
						end;
					end;
					if flag6 then
						game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadItem", flag6);
					end;
				end;
			end;
		end);
	end;
end);
local tbl6 = getgenv().Setting["Ignore Devil Fruit"] or {};
checkraidbounty = function(arg)
	for _, child in pairs(game.Workspace._WorldOrigin.Locations:GetChildren()) do
		if string.find(child.Name, "Island") and game.Workspace._WorldOrigin.Locations:FindFirstChild(child.Name)
			and (child.Position - arg.HumanoidRootPart.Position).Magnitude <= 1000
		then
			return true;
		end;
	end;
	return false;
end;
checksafezone = function(arg)
	for _, child in pairs(game:GetService("Workspace")._WorldOrigin.SafeZones:GetChildren()) do
		if child:IsA("Part")
			and (child.Position - arg.HumanoidRootPart.Position).Magnitude <= (child:FindFirstChildOfClass("SpecialMesh") and child:FindFirstChildOfClass("SpecialMesh").Scale.X or child.Size.X) / 2
			and arg.Humanoid.Health / arg.Humanoid.MaxHealth >= 0.9
		then
			return true;
		end;
	end;
	return false;
end;
getgenv().tableblacklistplayer = {};
ValidPvpTarget = function(arg)
	local playerFromCharacter = game.Players:GetPlayerFromCharacter(arg);
	if not playerFromCharacter or playerFromCharacter == localPlayer or playerFromCharacter:GetAttribute("PvpDisabled") or localPlayer.Team == game.Teams.Marines and playerFromCharacter.Team == localPlayer.Team
		or math.abs((FindPath(playerFromCharacter, "Data", "Level") or { Value = 0 }).Value - localPlayer.Data.Level.Value) >= 525
	then
		return false;
	end;
	for _, v18 in ipairs(game:GetService("CollectionService"):GetTagged("PvpSessionComponent")) do
		local v19 = v18:FindFirstChild("pvpArenaPointer");
		if v19 and v19.Value and (v18:IsDescendantOf(playerFromCharacter) or v18:IsDescendantOf(arg)) then
			return false;
		end;
	end;
	local flag6 = arg:FindFirstChild("HumanoidRootPart");
	if flag6 then
		flag6 = flag6.Position.Y > -1000;
		if flag6 then
			local v18 = arg:FindFirstChildWhichIsA("ForceField");
			flag6 = not v18;
			if not v18 then return not arg:FindFirstChild("TempSafeZone"); end;
		end;
	end;
	return flag6;
end;
ClosestPlayerFarmBounty = function()
	if localPlayer.Character then
		local humanoidRootPart = localPlayer.Character:FindFirstChild("HumanoidRootPart");
		if humanoidRootPart then
			local Workspace = game:GetService("Workspace");
			local n7 = 25000;
			local v18;
			for _, child in pairs(Workspace.Characters:GetChildren()) do
				if child:IsA("Model") and child.Name ~= localPlayer.Name then
					local v19 = child.Name;
					if not table.find(getgenv().tableblacklistplayer, v19) and game.Players:FindFirstChild(child.Name)
						and child:FindFirstChild("HumanoidRootPart") and ValidPvpTarget(child)
						and not table.find(tbl6, (FindPath(game.Players, child.Name, "Data", "DevilFruit") or {}).Value)
					then
						local v20 = (child.HumanoidRootPart.Position - humanoidRootPart.Position).magnitude;
						if v20 < n7 then
							n7 = v20;
							v18 = child;
						end;
					end;
				end;
			end;
			return v18;
		end;
	end;
	return nil;
end;
getgenv().Checkcdallskill = function(arg)
	local n7 = 0;
	for k, v18 in next, Setting.Weapons, nil do
		local v19 = v18.Enable and NameWeapon(k);
		for k2, v20 in next, v19 and v18.Skills or {}, nil do
			if v20.Enable then
				if ToolSkillList(v19) then
					if Checkcdskill(v19, k2) then
						if getgenv().Setting["Method Use Skill"]["Use Number"] then
							if getgenv().Setting["Use random skill if player target low health"].Enabled then
								local v21 = arg.Humanoid.Health;
								if getgenv().Setting["Use random skill if player target low health"]["Low Health"] > v21
									and getgenv().Setting["Use random skill if player target low health"].Enabled
								then
									return k, k2;
								end;
							elseif getgenv().Setting["Use random skill if player target low health"].Enabled then
								return k, k2;
							end;
							n7 += 1;
							continue;
						end;
						return k, k2;
					end;
					continue;
				end;
				LoadToolSkills(k, v19);
				return n7;
			end;
		end;
	end;
	return n7;
end;
SpamRandomSkill = function(arg)
	local v18, v19 = Checkcdallskill(arg);
	if v18 and v19 then
		getgenv().CanuseskillMacro = true;
		if localPlayer:DistanceFromCharacter(arg.HumanoidRootPart.Position) <= 100 then
			equipwp(v18);
			local v20 = checkskill(v19, v18);
			if v20 then
				wait(0.1);
				game:GetService("VirtualInputManager"):SendKeyEvent(true, v20, false, game);
				local now = tick();
				repeat
					wait();
				until getgenv().Setting.Weapons[v18].Skills[v20].HoldTime + 0.11 <= tick() - now;
				game:GetService("VirtualInputManager"):SendKeyEvent(false, v20, false, game);
			end;
		end;
	else
		getgenv().CanuseskillMacro = false;
	end;
end;
SpamLast = 0;
SpamAllSkill = function(arg)
	local flag6 = false;
	for k, v18 in next, getgenv().Setting.Weapons, nil do
		local v19 = v18.Enable and NameWeapon(k);
		for k2, v20 in next, v19 and v18.Skills or {}, nil do
			if v20.Enable and not ToolSkillList(v19) then
				LoadToolSkills(k, v19);
				flag6 = true;
			elseif v20.Enable and Checkcdskill(v19, k2) then
				flag6 = true;
				if localPlayer:DistanceFromCharacter(arg.HumanoidRootPart.Position) <= 100 then
					if not localPlayer.Character:FindFirstChild(v19) then
						task.wait(math.max(0, 0.15 - (os.clock() - SpamLast)));
						equipwp(k);
						local v21 = os.clock();
						repeat
							task.wait();
						until localPlayer.Character:FindFirstChild(v19) or os.clock() - v21 > 1;
						task.wait(0.1);
					end;
					game:GetService("VirtualInputManager"):SendKeyEvent(true, k2, false, game);
					game:GetService("VirtualInputManager"):SendKeyEvent(false, k2, false, game);
					SpamLast = os.clock();
				end;
			end;
		end;
	end;
	getgenv().CanuseskillMacro = flag6;
end;
getgenv().CanuseskillMacro = true;
UseMacro = function(arg)
	if localPlayer.Character:FindFirstChild("Humanoid") and localPlayer.Character.Humanoid.Health <= 0 then
		numberMacro = 1;
	end;
	local v18, v19, v20, v21 = getSkill();
	print(v18, v19, v20, v21);
	if v18 and v19 and v20 and v21 then
		getgenv().CanuseskillMacro = true;
		if localPlayer:DistanceFromCharacter(arg.HumanoidRootPart.Position) <= 100 then
			equipwp(v19);
			if game.Players.LocalPlayer.Character:FindFirstChild(NameWeapon(v19)) then
				wait(0.1);
				game:GetService("VirtualInputManager"):SendKeyEvent(true, v21, false, game);
				local now = tick();
				repeat
					task.wait();
				until v20 <= tick() - now or localPlayer.Character.Humanoid.Health <= 0;
				game:GetService("VirtualInputManager"):SendKeyEvent(false, v21, false, game);
				local now2 = tick();
				repeat
					task.wait();
				until not checkskill(v21, v19) or tick() - now2 > 1 or localPlayer.Character.Humanoid.Health <= 0;
				if not checkskill(v21, v19) then
					numberMacro = numberMacro + 1;
				end;
			end;
		end;
	elseif numberMacro < getHighestNumber() then
		getgenv().CanuseskillMacro = false;
	else
		numberMacro = 1;
		getgenv().CanuseskillMacro = true;
	end;
end;
local Mouse = require(game:GetService("ReplicatedStorage").Mouse);
GetPlayerHunt = function()
	if not getgenv().Hopserver then
		local v18 = ClosestPlayerFarmBounty();
		if v18 then
			local now = tick();
			local n7 = getgenv().Setting["Aim Prediction"] or 0.5;
			getgenv().TartgetPlayer = v18;
			fn17(v18.Name);
			local v19;
			pcall(function()
				repeat
					wait();
					if localPlayer.Character then
						local humanoidRootPart = localPlayer.Character:FindFirstChild("HumanoidRootPart");
						if humanoidRootPart and v18:FindFirstChild("HumanoidRootPart")
							and (v18.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude > 1000
						then
							now = tick();
						end;
					end;
					getgenv().CFrameAimbot = CFrame.new(v18.HumanoidRootPart.CFrame.p, v18.HumanoidRootPart.Position + v18.HumanoidRootPart.Velocity / n7);
					Mouse.Hit = v18.HumanoidRootPart.CFrame;
					Mouse.Target = v18;
					v19 = math.floor(v18.Humanoid.Health);
					fn17(v18.Name .. " " .. v19 .. " Health " .. "Distance " .. math.floor(localPlayer:DistanceFromCharacter(v18.HumanoidRootPart.Position)));
				until not v18 or not v18.Parent or v18.Humanoid.Health <= 0 or checksafezone(v18) or checkraidbounty(v18) or tick() - now >= 120 or tick() - now >= 20 and v18.Humanoid.Health / v18.Humanoid.MaxHealth >= 0.9 or checkattackplayuer(v18) or getgenv().SkipPlayer or not ValidPvpTarget(v18);
			end);
			getgenv().SkipPlayer = false;
			getgenv().TartgetPlayer = nil;
			table.insert(tableblacklistplayer, v18.Name);
		end;
	end;
end;
spawn(function()
	while wait() do
		local ok3, result5 = pcall(function()
			local v18 = getgenv().TartgetPlayer;
			if v18 and not getgenv().Setting["Use Skill Fast"] then
				if not getgenv().Setting["Method Use Skill"]["Use Number"]
					or (not getgenv().Setting["Use random skill if player target low health"].Enabled or v18.Humanoid.Health < getgenv().Setting["Use random skill if player target low health"]["Low Health"]) and getgenv().Setting["Use random skill if player target low health"].Enabled
				then
					numberMacro = 1;
					SpamRandomSkill(v18);
				else
					UseMacro(v18);
				end;
			end;
		end);
		if result5 then
			print(result5);
		end;
	end;
end);
spawn(function()
	while task.wait() do
		if getgenv().Setting["Use Skill Fast"] and getgenv().TartgetPlayer then
			pcall(SpamAllSkill, getgenv().TartgetPlayer);
		end;
	end;
end);
spawn(function()
	while wait() do
		pcall(function()
			local ok3, result5 = pcall(function()
				GetPlayerHunt();
			end);
			if result5 then
				print(result5);
			end;
		end);
	end;
end);
local v18;
hasCooldownChanged = function(arg)
	local v19 = arg:GetAttributes();
	if not v18 then
		v18 = arg:GetAttributes();
	end;
	for k, v20 in next, v19, nil do
		if not string.find(k, "GunCooldown") and not string.find(k, "MeleeCooldown") and not string.find(k, "SwordCooldown")
			and not string.find(k, "BloxFruitCooldown")
		then
			continue;
		end;
		if v20 > 0 and v18[k] ~= v20 then
			v18 = v19;
			return true;
		end;
	end;
	return false;
end;
spawn(function()
	while task.wait() do
		pcall(function()
			if Starthop1 then return; end;
			local v19 = getgenv().TartgetPlayer;
			if workspace._WorldOrigin:FindFirstChild("VArenaDimension") then
				SafeZone = true;
				local portalEye = workspace._WorldOrigin.VArenaDimension.PortalEye;
				repeat
					wait();
					toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, portalEye.Position, portalEye.CFrame);
				until not (workspace._WorldOrigin:FindFirstChild("VArenaDimension") and v19 and v19.Parent and localPlayer.Character.Humanoid.Health ~= 0);
				SafeZone = false;
			end;
			if getgenv().Setting.SafeZone.Enable then
				local health = localPlayer.Character.Humanoid.Health;
				if getgenv().Setting.SafeZone.LowHealth < health or SafeZone then
					local health2 = localPlayer.Character.Humanoid.Health;
					if getgenv().Setting.SafeZone.MaxHealth <= health2 and SafeZone then
						SafeZone = false;
					end;
				else
					SafeZone = true;
					if getgenv().Tween then
						getgenv().Tween:Pause();
						getgenv().Tween:Cancel();
					end;
					localPlayer.Character.HumanoidRootPart.CFrame = localPlayer.Character.HumanoidRootPart.CFrame + Vector3.new(0, 140, 0);
				end;
				if SafeZone and v19 then
					local v20 = v19.HumanoidRootPart.Position;
					local v21 = v19.HumanoidRootPart.CFrame;
					toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v20, v21 * CFrame.new(0, getgenv().Setting.SafeZone["Teleport Y"], 0));
					return;
				end;
			end;
			if getgenv().Setting["Dodge Skill Player"] and v19 and hasCooldownChanged(v19) then
				SafeZone = true;
				local now = tick();
				while true do
					wait();
					local v20 = v19.HumanoidRootPart.Position;
					local v21 = v19.HumanoidRootPart.CFrame;
					toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v20, v21 * CFrame.new(0, 0, 200));
					if tick() - now >= 0.5 then
						SafeZone = false;
						return;
					end;
				end;
			end;
		end);
	end;
end);
spawn(function()
	while wait() do
		local ok3, result5 = pcall(function()
			if getgenv().IsPlayerDead() or SafeZone then return; end;
			local v19 = getgenv().TartgetPlayer;
			if not (v19 and getgenv().CanuseskillMacro and localPlayer.Character.Humanoid.Health > 0
				and localPlayer.Character:FindFirstChild("HumanoidRootPart"))
			then
				return;
			end;
			if game.Players.LocalPlayer.Character.Stun.Value ~= 0 then
				if game.Players.LocalPlayer.Character.Stun.Value >= 0.4 then
					local now = tick();
					repeat
						task.wait();
						local v20 = v19.HumanoidRootPart.Position;
						local v21 = v19.HumanoidRootPart.CFrame;
						toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v20, v21 * CFrame.new(0, 150, 50));
					until tick() - now >= 2;
				end;
			elseif localPlayer:DistanceFromCharacter(v19.HumanoidRootPart.Position) < 250 then
				if getgenv().Tween then
					getgenv().Tween:Pause();
					getgenv().Tween:Cancel();
				end;
				getgenv().noclip = true;
				if NameWeapon("Gun") and localPlayer.Character:FindFirstChild(NameWeapon("Gun")) then
					localPlayer.Character.HumanoidRootPart.CFrame = v19.HumanoidRootPart.CFrame * CFrame.new(0, 25, 5);
				else
					localPlayer.Character.HumanoidRootPart.CFrame = v19.HumanoidRootPart.CFrame * CFrame.new(0, 0, 7);
				end;
			else
				local v20 = v19.HumanoidRootPart.Position;
				local v21 = v19.HumanoidRootPart.CFrame;
				toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v20, v21 * CFrame.new(0, 0, 7));
			end;
		end);
		if result5 then
			print(result5);
		end;
	end;
end);
CDGun = function()
	if localPlayer.Character:FindFirstChild(NameWeapon("Gun")) then
		return localPlayer.Character[NameWeapon("Gun")].Cooldown.Value;
	elseif localPlayer.Backpack:FindFirstChild(NameWeapon("Gun")) then
		return localPlayer.Backpack[NameWeapon("Gun")].Cooldown.Value or 0;
	end;
end;
GetGunValidator = function(arg)
	local v19 = getupvalues(arg);
	local n7;
	for k, v20 in pairs(v19) do
		if v20 == 0x10000000000 then
			n7 = k - 2;
			break;
		end;
	end;
	if not n7 then
		error("Dragonstorm: shot code not found");
	end;
	local v20 = v19[n7 - 3];
	local v21 = v19[n7 - 2];
	local v22 = v19[n7 + 1];
	local v23 = v19[n7 + 2];
	local n8 = v19[n7 + 3] + 1;
	local n9 = ((v19[n7 - 1] * v21 + v20 * v19[n7]) % v22 * v22 + v20 * v21) % v23;
	local v24 = math.floor(n9 / v22);
	debug.setupvalue(arg, n7 - 1, v24);
	debug.setupvalue(arg, n7 - 3, n9 - v24 * v22);
	debug.setupvalue(arg, n7 + 3, n8);
	return math.floor(n9 / v23 * 0xFFFFFF), n8;
end;
ShootGunGeneric = function(arg, arg2, arg3)
	local ok3, result5 = pcall(getthreadidentity);
	if ok3 and result5 then
		pcall(function()
			setthreadidentity(2);
			arg(arg2, arg3);
		end);
		pcall(setthreadidentity, result5);
	else
		pcall(arg, arg2, arg3);
	end;
end;
ShootM1 = function(arg)
	spawn(function()
		pcall(function()
			local character = localPlayer.Character;
			local v19 = NameWeapon("Gun");
			local child, v20;
			if character then
				if v19 then
					child = character:FindFirstChild(v19);
					if not arg then
						v20 = arg;
					end;
				else
					child = v19;
				end;
			else
				child = character;
			end;
			if (not character or not v19) and not arg then return; end;
			if arg then
				v20 = arg:FindFirstChild("HumanoidRootPart") or arg.PrimaryPart;
			end;
			if not child or not v20 or RequireGame(game:GetService("ReplicatedStorage").Modules.CombatUtil):IsGunReloading(child) then
				return;
			end;
			local v21 = getupvalues(RequireGame(game:GetService("ReplicatedStorage").Controllers.CombatController).Attack)[9];
			if type(v21) ~= "function" then return; end;
			if v19 == "Dragonstorm" then
				local v22, v23 = GetGunValidator(v21);
				game.ReplicatedStorage.Remotes.Validator2:FireServer(v22, v23);
				game.ReplicatedStorage.Modules.Net:FindFirstChild("RE/ShootGunEvent"):FireServer(v20.Position, { v20 });
				return;
			end;
			local v22;
			for _, v23 in ipairs(getupvalues(v21)) do
				if type(v23) == "table" and type(_rawget(v23, "getTargetInfo")) == "function" then
					v22 = v23;
					break;
				end;
				v22 = nil;
			end;
			if not v22 then return; end;
			local v23 = v22.getTargetInfo;
			local UserInputService = game:GetService("UserInputService");
			v22.getTargetInfo = function()
				return { Part = v20 };
			end;
			local touch;
			if UserInputService.TouchEnabled then
				touch = not UserInputService.MouseEnabled and Enum.UserInputType.Touch;
			end;
			if not touch then
				touch = Enum.UserInputType.MouseButton1;
			end;
			local tbl7 = { UserInputType = touch, Position = Vector3.new(0, 0, 0) };
			if v19 ~= "Skull Guitar" and v19 ~= "Cannon" then
				ShootGunGeneric(v21, child, tbl7);
			elseif typeof(getthreadidentity) == "function" and typeof(setthreadidentity) == "function" then
				local v24 = getthreadidentity();
				pcall(function()
					setthreadidentity(2);
					v21(child, tbl7);
				end);
				pcall(setthreadidentity, v24);
			end;
			v22.getTargetInfo = v23;
		end);
		wait(NameWeapon("Gun") and CDGun() or 0.1);
		if CountHit <= 2 then
			CountHit = CountHit + 1;
		end;
	end);
end;
clickgunandmeleeorsword = function()
	if getgenv().Setting["Method Click"]["Click Gun"]
		and (getgenv().Setting["Method Click"]["Click Sword"] or getgenv().Setting["Method Click"]["Click Melee"] or getgenv().Setting["Method Click"]["Click Fruit"])
	then
		return true;
	end;
end;
local str7 = "Gun";
spawn(function()
	while wait() do
		local ok3, result5 = pcall(function()
			if getgenv().IsPlayerDead() or SafeZone then return; end;
			local v19 = getgenv().TartgetPlayer;
			if not v19 or getgenv().CanuseskillMacro then return; end;
			if getgenv().Setting["Method Click"]["Click Gun"]
				and not (v19.Humanoid.Health <= getgenv().Setting["Method Click"].LowHealth)
				and (clickgunandmeleeorsword() and str7 == "Gun" or not clickgunandmeleeorsword())
			then
				if localPlayer:DistanceFromCharacter(v19.HumanoidRootPart.Position) < 250 then
					if getgenv().Tween then
						getgenv().Tween:Pause();
						getgenv().Tween:Cancel();
					end;
					getgenv().noclip = true;
					localPlayer.Character.HumanoidRootPart.CFrame = v19.HumanoidRootPart.CFrame * CFrame.new(0, 25, 4);
				else
					local v20 = v19.HumanoidRootPart.Position;
					local v21 = v19.HumanoidRootPart.CFrame;
					toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v20, v21 * CFrame.new(0, 0, 2));
				end;
			elseif getgenv().Setting["Method Click"]["Click Melee"] or getgenv().Setting["Method Click"]["Click Sword"] then
				if v19.Humanoid.Health <= getgenv().Setting["Method Click"].LowHealth
					or (not clickgunandmeleeorsword() or str7 ~= "Melee") and clickgunandmeleeorsword()
				then
					toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v19.HumanoidRootPart.Position, v19.HumanoidRootPart.CFrame * CFrame.new(0, 260, 0));
				elseif localPlayer:DistanceFromCharacter(v19.HumanoidRootPart.Position) < 250 then
					if getgenv().Tween then
						getgenv().Tween:Pause();
						getgenv().Tween:Cancel();
					end;
					getgenv().noclip = true;
					task.spawn(function()
						localPlayer.Character.HumanoidRootPart.CFrame = v19.HumanoidRootPart.CFrame * CFrame.new(0, 0, 7);
					end);
				else
					local v20 = v19.HumanoidRootPart.Position;
					local v21 = v19.HumanoidRootPart.CFrame;
					toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v20, v21 * CFrame.new(0, 0, 2));
				end;
			elseif getgenv().Setting["Method Click"]["Click Fruit"] then
				local v20 = v19.Humanoid.Health;
				if getgenv().Setting["Method Click"].LowHealth >= v20
					or (not clickgunandmeleeorsword() or str7 ~= "Melee") and clickgunandmeleeorsword()
				then
					local v21 = v19.HumanoidRootPart.Position;
					local v22 = v19.HumanoidRootPart.CFrame;
					toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v21, v22 * CFrame.new(0, 260, 0));
				elseif localPlayer:DistanceFromCharacter(v19.HumanoidRootPart.Position) < 250 then
					if getgenv().Tween then
						getgenv().Tween:Pause();
						getgenv().Tween:Cancel();
					end;
					getgenv().noclip = true;
					task.spawn(function()
						localPlayer.Character.HumanoidRootPart.CFrame = v19.HumanoidRootPart.CFrame * CFrame.new(0, 0, 7);
					end);
				else
					local v21 = v19.HumanoidRootPart.Position;
					local v22 = v19.HumanoidRootPart.CFrame;
					toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v21, v22 * CFrame.new(0, 0, 2));
				end;
			else
				local v20 = v19.HumanoidRootPart.Position;
				local v21 = v19.HumanoidRootPart.CFrame;
				toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, v20, v21 * CFrame.new(0, 260, 0));
			end;
		end);
		if result5 then
			print(result5);
		end;
	end;
end);
spawn(function()
	while wait() do
		if CountHit >= 3 then
			CountHit = 0;
		end;
		if CountHit == 0 then
			str7 = "Gun";
		elseif CountHit >= 1 then
			str7 = "Melee";
		end;
	end;
end);
local fn19 = function(arg, arg2, arg3)
	local tbl7 = {};
	for _, v19 in pairs(arg:GetChildren()) do
		if v19:IsA("BasePart") and (v19.Position - arg2).magnitude <= arg3 then
			tbl7[#tbl7 + 1] = v19;
		end;
	end;
	return tbl7;
end;
GetAllChildAttack = function()
	local children = workspace:WaitForChild("Enemies"):GetChildren();
	local children2 = workspace:WaitForChild("Characters"):GetChildren();
	local tbl7 = {};
	for _, child in pairs(children) do
		table.insert(tbl7, child);
	end;
	for _, child in pairs(children2) do
		table.insert(tbl7, child);
	end;
	return tbl7;
end;
getgenv().getBladeHits = function(arg, arg2, arg3)
	local tbl7 = {};
	for _, v19 in pairs(GetAllChildAttack()) do
		local flag6 = v19:IsDescendantOf(game.Workspace) and v19 ~= arg and v19:FindFirstChild("HumanoidRootPart");
		if flag6 then
			local n7 = game.Players:GetPlayerFromCharacter(v19) and arg3 / 1.5 or arg3;
			local tbl8 = { flag6.Position };
			if flag6.Size.Y > 5 then
				tbl8[2] = (flag6.CFrame * CFrame.new(0, -flag6.Size.Y * 1.5 + 3, 0)).Position;
			end;
			for _, v20 in pairs(tbl8) do
				if (v20 - arg2[1].Position).Magnitude < 10 + n7 + flag6.Size.X / 2 then
					for _, v21 in pairs(fn19(v19, arg2[1].Position, n7 + flag6.Size.X / 2)) do
						tbl7[#tbl7 + 1] = v21;
					end;
					break;
				end;
			end;
		end;
	end;
	return tbl7;
end;
local reRegisterAttack = game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RE/RegisterAttack");
local v19 = require(game:GetService("ReplicatedStorage").Modules.Net):RemoteEvent("RegisterHit", true);
local tbl7 = {};
for _, v20 in pairs({
	"RightUpperArm", "RightLowerArm", "RightHand", "RightUpperLeg", "RightLowerLeg", "RightFoot", "LeftUpperArm",
	"LeftLowerArm", "LeftHand", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "UpperTorso", "LowerTorso", "Head",
}) do
	tbl7[v20] = true;
end;
AttackAOE = function(arg)
	local character = localPlayer.Character;
	local tbl8 = {};
	local tbl9 = {};
	local v20 = RequireGame(game:GetService("ReplicatedStorage").Modules.CombatUtil);
	local playerFromCharacter = game.Players:GetPlayerFromCharacter(character);
	local summoner = character:FindFirstChild("Summoner");
	for _, v21 in pairs(getgenv().getBladeHits(character, { character.HumanoidRootPart }, arg or 80)) do
		local v22 = v20:GetRigOfHitPart(v21);
		if v22 and not tbl9[v22] and tbl7[v21.Name] and v20:IsVulnerable(v22) then
			local v23 = v22:FindFirstChild("Summoner");
			if v22 ~= character and not (summoner and v22 == summoner.Value.Character) and (not playerFromCharacter or not v23 or v23.Value ~= playerFromCharacter)
			then
				tbl8[#tbl8 + 1] = { v22, v21 };
				tbl9[v22] = true;
			end;
		end;
	end;
	if #tbl8 > 0 then return tbl8; end;
	return nil;
end;
local Mouse2 = require(game.ReplicatedStorage.Mouse);
local fn20 = function(arg, arg2)
	local character = localPlayer.Character;
	local primaryPart;
	local flag6 = false;
	local flag7 = false;
	local v20;
	if character then
		primaryPart = character.PrimaryPart;
		if primaryPart then
			flag6 = true;
		else
			primaryPart = character:FindFirstChild("HumanoidRootPart");
			if arg then
				v20 = arg.PrimaryPart;
				if not v20 then
					flag7 = true;
				end;
			else
				v20 = arg;
			end;
		end;
	else
		primaryPart = character;
		flag6 = true;
	end;
	local v21, child;
	if flag6 then
		if arg then
			v20 = arg.PrimaryPart;
			flag7 = true;
		else
			v20 = arg;
			v21 = NameWeapon("Blox Fruit");
			if not (character and v21) then return false; end;
			child = character:FindFirstChild(v21) or not character:FindFirstChildOfClass("Tool") and localPlayer.Backpack:FindFirstChild(v21);
		end;
	end;
	if flag7 then
		if v20 then
			v21 = NameWeapon("Blox Fruit");
			if not (character and v21) then return false; end;
			child = character:FindFirstChild(v21) or not character:FindFirstChildOfClass("Tool") and localPlayer.Backpack:FindFirstChild(v21);
		else
			v20 = arg:FindFirstChild("HumanoidRootPart");
		end;
	end;
	if not v21 then
		v21 = NameWeapon("Blox Fruit");
		if character then
			if v21 then
				if not (character and v21) then return false; end;
				child = character:FindFirstChild(v21) or not character:FindFirstChildOfClass("Tool") and localPlayer.Backpack:FindFirstChild(v21);
			else
				child = v21;
			end;
		else
			child = character;
		end;
	end;
	if not primaryPart or not v20 or not child or os.clock() - (FruitM1At or 0) < 0.12 then
		return false;
	end;
	FruitM1At = os.clock();
	local v22 = v20.Position;
	local leftClickRemote = child:FindFirstChild("LeftClickRemote");
	local remoteFunction = child:FindFirstChild("RemoteFunction");
	local remoteEvent = child:FindFirstChild("RemoteEvent");
	if leftClickRemote then
		if v21 == "Mammoth-Mammoth" then
			leftClickRemote:FireServer(v22);
		elseif string.find(v21, "Leopard") or string.find(v21, "Dough") then
			reRegisterAttack:FireServer(0.4);
			v19:FireServer(v20, { { arg, v20 } });
		else
			leftClickRemote:FireServer((v22 - primaryPart.Position).Unit, 1);
			if arg2 then
				leftClickRemote:FireServer(((Mouse2.Hit.Position - primaryPart.Position) * Vector3.new(1, 0, 1)).Unit, 1);
			end;
		end;
		return true;
	elseif not remoteFunction then
		return false;
	end;
	if remoteEvent then
		remoteEvent:FireServer(v22);
	end;
	remoteFunction:InvokeServer("TAP");
	return true;
end;
M1Debug = { Reason = "idle", Swings = 0 };
AttackMelee = function(arg)
	local character = localPlayer.Character;
	local tool = character:FindFirstChildOfClass("Tool");
	local humanoid = character:FindFirstChildOfClass("Humanoid");
	if not tool or not humanoid then
		M1Debug.Reason = "no tool held";
		return;
	end;
	local v20 = os.clock();
	local v21 = MeleeReadyAt;
	if v21 and v20 < v21 then
		M1Debug.Reason = "swing cooldown";
		return;
	end;
	local v22 = RequireGame(game:GetService("ReplicatedStorage").Modules.CombatUtil);
	local v23 = v22:GetMovesetAnimCache(humanoid);
	local v24 = v22:GetWeaponName(tool);
	local v25 = v22:GetWeaponData(v24);
	if not v23 or not v25 then
		M1Debug.Reason = "no anim cache / weapon data for " .. tostring(v24);
		return;
	end;
	if not v22:CanAttack(character, v25.WeaponType) then
		M1Debug.Reason = "CanAttack false (stun/busy/sit/tap cooldown)";
		return;
	end;
	local v26 = AttackAOE(arg);
	if not v26 then
		M1Debug.Reason = "no vulnerable target in reach";
		return;
	end;
	local n7 = (MeleeCombo or 0) % #v25.Moveset.Basic + 1;
	local v27 = v23[v22:GetPureWeaponName(v24) .. "-basic" .. n7];
	if not v27 then
		M1Debug.Reason = "no animation basic" .. n7;
		return;
	end;
	M1Debug.Reason = "swung";
	M1Debug.Swings = M1Debug.Swings + 1;
	MeleeCombo = n7;
	local n8 = v27:GetAttribute("SpeedMult") or 1;
	local n9 = v27.Length / n8;
	reRegisterAttack:FireServer(n9, n7);
	v19:FireServer(table.remove(v26, 1)[2], v26);
	v27:Play(0.100000001, 1, n8);
	getgenv().tickClick = tick();
	local v28 = os.clock();
	local v29 = getgenv().Setting["Method Click"]["Delay Click"];
	local n10 = n9 * v22:GetAttackCancelMultiplier();
	local attribute = character:GetAttribute("AttackSpeedMultiplier");
	MeleeReadyAt = v28 + math.max(v29, n10 / (attribute or 1));
end;
AttackFunction = function(arg)
	if localPlayer.Character.Stun.Value ~= 0 then
		M1Debug.Reason = "stunned";
	elseif getgenv().tickClick and tick() - getgenv().tickClick < 3 + getgenv().Setting["Method Click"]["Delay Click"] then
		M1Debug.Reason = "throttle 3 + Delay Click";
	elseif getgenv().Setting["Method Click"]["Click Fruit"] then
		return fn20(arg);
	else
		AttackMelee(80);
	end;
end;
FastDebug = "idle";
FastClickEnabled = function()
	local v20 = getgenv().Setting and getgenv().Setting["Fast Auto Click"];
	return type(v20) == "table" and v20.Enable;
end;
FastAutoClick = function()
	if getgenv().Setting["Fast Auto Click"]["Only Break Ken"] then
		local v20 = getgenv().TartgetPlayer;
		if not v20 then
			FastDebug = "break ken: enemy ken not active";
			return;
		end;
		local playerFromCharacter = game.Players:GetPlayerFromCharacter(v20);
		if not playerFromCharacter or not playerFromCharacter:GetAttribute("KenActive") then
			FastDebug = "break ken: enemy ken not active";
			return;
		end;
		local attribute = playerFromCharacter:GetAttribute("KenDodgesLeft");
		if not attribute or attribute <= 0 then
			FastDebug = "break ken: enemy ken not active";
			return;
		end;
	end;
	local v20 = NameWeapon("Blox Fruit");
	if v20 and localPlayer.Character:FindFirstChild(v20) then
		local v21 = AttackAOE(80);
		if not v21 then
			FastDebug = "fruit: no target in reach";
		else
			FastDebug = "fruit " .. v20;
			return fn20(v21[1][1]);
		end;
	elseif localPlayer.Character.Stun.Value == 0 then
		local v21 = AttackAOE(80);
		if v21 then
			FastDebug = "click";
			reRegisterAttack:FireServer(0);
			v19:FireServer(table.remove(v21, 1)[2], v21);
		else
			FastDebug = "no target in reach";
		end;
	else
		FastDebug = "stunned";
	end;
end;
spawn(function()
	while task.wait() do
		if FastClickEnabled() then
			pcall(FastAutoClick);
		end;
	end;
end);
DoubleDamageStep = function()
	local character = localPlayer.Character;
	local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart");
	local v20 = NameWeapon("Blox Fruit");
	if not v20 then return; end;
	local child = localPlayer.Backpack:FindFirstChild(v20) or character:FindFirstChild(v20);
	if not child then return; end;
	local leftClickRemote = child:FindFirstChild("LeftClickRemote");
	if not leftClickRemote or not humanoidRootPart then return; end;
	local v21 = AttackAOE(80);
	if v21 then
		local v22 = v21[1][1];
		if getgenv().Setting["Double Damage"]["Only Break Ken"] then
			local playerFromCharacter = game.Players:GetPlayerFromCharacter(v22);
			if not playerFromCharacter or not playerFromCharacter:GetAttribute("KenActive") then return; end;
			local attribute = playerFromCharacter:GetAttribute("KenDodgesLeft");
			if not attribute or attribute <= 0 then return; end;
		end;
		local n7 = v22.HumanoidRootPart.Position - humanoidRootPart.Position;
		if n7.Magnitude > 0 and n7.Magnitude < 70 then
			leftClickRemote:FireServer(n7.Unit, 1);
		end;
	end;
end;
spawn(function()
	while task.wait(0.12) do
		local v20 = getgenv().Setting["Double Damage"];
		if type(v20) == "table" and v20.Enable then
			pcall(DoubleDamageStep);
		end;
	end;
end);
spawn(function()
	while wait(5) do
		pcall(function()
			local v20 = getgenv().TartgetPlayer;
			local character = localPlayer.Character;
			local humanoid = character and character:FindFirstChildOfClass("Humanoid");
			print("[FAST]", "enabled", tostring(FastClickEnabled()), "|", FastDebug);
			print("[MOVE]", "target", v20 and v20.Name or "none", "| hop", tostring(getgenv().Hopserver), "| entrance", tostring(EntranceInFlight), "| tween", tostring(getgenv().Tween and getgenv().Tween.Alive), "| sit", tostring(humanoid and humanoid.Sit), "| dead", tostring(getgenv().IsPlayerDead()), "| macro", tostring(getgenv().CanuseskillMacro));
			if v20 and character then
				local tool = character:FindFirstChildOfClass("Tool");
				print("[M1]", M1Debug.Reason, "| swings", M1Debug.Swings, "| macro", tostring(getgenv().CanuseskillMacro), "| dist", math.floor(localPlayer:DistanceFromCharacter(v20.HumanoidRootPart.Position)), "| targetHP", math.floor(v20.Humanoid.Health), "| held", tool and tool.Name);
				local tbl8 = {};
				for k, v21 in next, Setting.Weapons, nil do
					local v22 = v21.Enable and NameWeapon(k);
					for _, v23 in ipairs(ToolSkillList(v22) or {}) do
						local n7 = #tbl8 + 1;
						local v24 = v23.Key;
						local str8 = v23.ReadCooldown and string.format("%.2f", v23.ReadCooldown()) or "?";
						local str9 = Checkcdskill(v22, v23.Key) and "(ready)" or "";
						tbl8[n7] = k .. "." .. v24 .. "=" .. str8 .. str9;
					end;
				end;
				print("[M1] skills", table.concat(tbl8, " "));
			end;
		end);
	end;
end);
spawn(function()
	while wait() do
		local ok3, result5 = pcall(function()
			local v20 = getgenv().TartgetPlayer;
			if not v20 or getgenv().CanuseskillMacro or FastClickEnabled() then return; end;
			if CountHit >= 10 then
				CountHit = 0;
			end;
			if getgenv().Setting["Method Click"]["Click Gun"]
				and not (v20.Humanoid.Health <= getgenv().Setting["Method Click"].LowHealth)
				and (clickgunandmeleeorsword() and str7 == "Gun" or not clickgunandmeleeorsword())
			then
				if localPlayer:DistanceFromCharacter(v20.HumanoidRootPart.Position) >= 250 then
					equipwp("Gun");
					ShootM1(v20);
				end;
				return;
			end;
			local goTo;
			if getgenv().Setting["Method Click"]["Click Melee"] or getgenv().Setting["Method Click"]["Click Sword"] then
				local v21 = v20.Humanoid.Health;
				if not (getgenv().Setting["Method Click"].LowHealth < v21) then
					return;
				elseif clickgunandmeleeorsword() and str7 == "Melee" then
					if not (localPlayer:DistanceFromCharacter(v20.HumanoidRootPart.Position) < 70) then
						return;
					end;
				else
					goTo = 1;
				end;
			elseif not getgenv().Setting["Method Click"]["Click Fruit"] then
				return;
			else
				local v21 = v20.Humanoid.Health;
				if not (getgenv().Setting["Method Click"].LowHealth < v21) then
					return;
				elseif clickgunandmeleeorsword() and str7 == "Melee" then
					goTo = 2;
				else
					goTo = 1;
				end;
			end;
			if goTo == 1 then
				if clickgunandmeleeorsword() then return; end;
				goTo = 2;
			end;
			if goTo ~= 2 or localPlayer:DistanceFromCharacter(v20.HumanoidRootPart.Position) < 70 then
				if getgenv().Tween then
					getgenv().Tween:Pause();
					getgenv().Tween:Cancel();
				end;
				getgenv().noclip = true;
				if getgenv().Setting["Method Click"]["Click Melee"] then
					equipwp("Melee");
				elseif getgenv().Setting["Method Click"]["Click Fruit"] then
					equipwp("Blox Fruit");
				else
					equipwp("Sword");
				end;
				AttackFunction(v20);
			end;
		end);
		if result5 then
			print(result5);
		end;
	end;
end);
spawn(function()
	while wait() do
		pcall(function()
			if not getgenv().IsPlayerDead() and getgenv().Setting["Race V4"].Enable then
				if game.Players.LocalPlayer.Character:FindFirstChild("RaceEnergy")
					and game.Players.LocalPlayer.Character.RaceEnergy.Value >= 1
					and game.Players.LocalPlayer.Character:FindFirstChild("RaceTransformed")
					and not game.Players.LocalPlayer.Character.RaceTransformed.Value
				then
					(game:GetService("Players").LocalPlayer.Backpack:FindFirstChild("Awakening") or game.Players.LocalPlayer.Character:FindFirstChild("Awakening")).RemoteFunction:InvokeServer(unpack({ true }));
				end;
				if game.Players.LocalPlayer.Character:FindFirstChild("RaceTransformed")
					and game.Players.LocalPlayer.Character.RaceTransformed.Value
					and (game:GetService("Players").LocalPlayer.Data.Race.Value == "Mink" or game:GetService("Players").LocalPlayer.Data.Race.Value == "Ghoul")
					and getgenv().Setting["Spam Dash"]
				then
					game:GetService("ReplicatedStorage").Remotes.CommE:FireServer(unpack({ "Dodge", [3] = 0, [4] = true, [5] = 0 }));
				end;
			end;
		end);
	end;
end);
ObservationActive = function()
	local ok3, result5 = pcall(function()
		return game:GetService("ReplicatedStorage").Events.IsObservationActive:Invoke();
	end);
	if ok3 then return result5 == true; end;
	return game:GetService("Lighting").Blur.Enabled;
end;
TurnOnObservation = function()
	local character = localPlayer.Character;
	if character and not (character:FindFirstChild("KenDisabled") or ObservationActive()) then
		local ok3, result5 = pcall(function()
			return RequireGame(game:GetService("ReplicatedStorage").Global).OM;
		end);
		if ok3 and result5 then
			result5:setActive(true);
			game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("Ken", true);
		end;
	end;
end;
FFCMatch = function(arg, arg2)
	for _, v20 in pairs(arg:GetChildren()) do
		if string.match(v20.Name, arg2) then return v20; end;
	end;
	return nil;
end;
require(game:GetService("ReplicatedStorage").Util.CameraShaker):Stop();
require(game.ReplicatedStorage.Util.CameraShaker):Stop();
spawn(function()
	while wait() do
		pcall(function()
			if not getgenv().IsPlayerDead() then
				if game:GetService("Players").LocalPlayer.PlayerGui.Main.BottomHUDList.PvpDisabled.Visible then
					game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EnablePvp");
				end;
				if game.Players.LocalPlayer.Character:FindFirstChild("CharacterReady") then
					game.Players.LocalPlayer.Character.CharacterReady:Destroy();
				end;
				spawn(function()
					if getgenv().TartgetPlayer and localPlayer:DistanceFromCharacter(getgenv().TartgetPlayer.HumanoidRootPart.Position) <= 100
					then
						game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("ActivateAbility");
					end;
				end);
				if not ObservationActive() then
					game.Players.LocalPlayer.VisionRadius.Value = math.huge;
					TurnOnObservation();
					wait(2);
				end;
			end;
		end);
	end;
end);
spawn(function()
	while wait() do
		pcall(function()
			if not (FFCMatch(localPlayer.Character, "_BusoLayer1") or localPlayer.Character:FindFirstChild("HasBuso")) then
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Buso");
				wait(2);
			end;
		end);
	end;
end);
GetServerList = function()
	local v20 = getgenv().ServerListCache;
	if v20 and os.clock() - v20.At < 30 then return v20.List; end;
	local serverBrowser = game:GetService("ReplicatedStorage").__ServerBrowser;
	for i = 1, 3 do
		local flag6 = false;
		local v21;
		task.spawn(function()
			local ok3, result5 = pcall(serverBrowser.InvokeServer, serverBrowser, "list");
			if ok3 and type(result5) == "table" and next(result5) then
				v21 = result5;
			else
				v21 = nil;
			end;
			flag6 = true;
		end);
		local v22 = os.clock();
		repeat
			task.wait();
		until flag6 or os.clock() - v22 > 10;
		if v21 then
			getgenv().ServerListCache = { At = os.clock(), List = v21 };
			return v21;
		end;
		if i < 3 then
			task.wait(3.2);
		end;
	end;
	if v20 then
		local v21 = v20.List;
		if v21 then return v21; end;
	end;
	return {};
end;
HopToRandomServer = function()
	local tbl8 = getgenv().HopTried or {};
	local tbl9 = {};
	local v20 = getgenv().Setting["Select Region"];
	local v21 = GetServerList();
	getgenv().HopTried = tbl8;
	for k, v22 in pairs(v21) do
		if type(v22) == "table" and type(v22.Count) == "number" then
			local flag6 = k ~= game.JobId and not tbl8[k] and v22.Count >= 10 and v22.Count < game.Players.MaxPlayers;
			if v20 and v20.Enabled then
				local v23 = (v20.Region or {})[tostring(v22.Region):split(",")[1]];
				if not (flag6 and v23) then continue; end;
			elseif not flag6 then
				continue;
			end;
			tbl9[#tbl9 + 1] = k;
		end;
	end;
	local serverBrowser = game:GetService("ReplicatedStorage").__ServerBrowser;
	if getgenv().Setting["Hop High Bounty"] then
		table.sort(tbl9, function(arg, arg2)
			return (tonumber(v21[arg].Bounty) or 0) > (tonumber(v21[arg2].Bounty) or 0);
		end);
	end;
	while #tbl9 > 0 do
		local v22 = table.remove(tbl9, math.random(getgenv().Setting["Hop High Bounty"] and math.min(#tbl9, 10) or #tbl9));
		tbl8[v22] = true;
		getgenv().AimHookOff();
		task.delay(15, getgenv().AimHookOn);
		if pcall(serverBrowser.InvokeServer, serverBrowser, "teleport", v22) then return true; end;
		getgenv().AimHookOn();
	end;
	return false;
end;
HopServer = function()
	while task.wait(5) do
		HopToRandomServer();
	end;
end;
spawn(function()
	while task.wait(1) do
		pcall(function()
			local v20 = FindPath(game:GetService("CoreGui"), "RobloxPromptGui", "promptOverlay", "ErrorPrompt");
			if v20 and v20.Visible then
				local v21 = FindPath(v20, "MessageArea", "ErrorFrame", "ErrorMessage");
				if v21 then
					local v22 = v21.Text;
					if not (not v22 or v22 == "" or string.find(v22, "Teleport")
						or tick() - (getgenv().LastRejoin or 0) <= 15)
					then
						getgenv().LastRejoin = tick();
						local doRejoin = game:GetService("ReplicatedStorage").Remotes:FindFirstChild("DoRejoin");
						if not doRejoin then
							return game:GetService("TeleportService"):TeleportReconnect();
						end;
						doRejoin:FireServer();
					end;
				end;
			end;
		end);
	end;
end);
spawn(function()
	while wait() do
		pcall(function()
			if not getgenv().IsPlayerDead() and not ((getgenv().TartgetPlayer or ClosestPlayerFarmBounty()) and not getgenv().Hopserver)
			then
				getgenv().Hopserver = true;
				toTarget(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position, Vector3.new(-12463.8740234375, 374.91445922851562, -7523.77392578125), CFrame.new(-12463.8740234375, 374.91445922851562, -7523.77392578125) * CFrame.new(0, 2500, 0));
				if localPlayer.PlayerGui.Main.BottomHUDList.InCombat.Visible and not game:GetService("Players").LocalPlayer.PlayerGui.Main.BottomHUDList.InCombatBottom.Visible
					or not game:GetService("Players").LocalPlayer.PlayerGui.Main.BottomHUDList.InCombat.Visible
				then
					HopServer();
				end;
			end;
		end);
	end;
end);
spawn(function()
	local _game = game;
	local lighting = _game.Lighting;
	local terrain = _game.Workspace.Terrain;
	terrain.WaterWaveSize = 0;
	terrain.WaterWaveSpeed = 0;
	terrain.WaterReflectance = 0;
	terrain.WaterTransparency = 0;
	lighting.GlobalShadows = false;
	lighting.FogEnd = 0x218711A00;
	lighting.Brightness = 0;
	settings().Rendering.QualityLevel = "Level01";
	for _, descendant in pairs(_game:GetDescendants()) do
		if descendant:IsA("Part") or descendant:IsA("Union") or descendant:IsA("CornerWedgePart") or descendant:IsA("TrussPart") then
			descendant.Material = "Plastic";
			descendant.Reflectance = 0;
		elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
			descendant.Transparency = 1;
		elseif descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") and descendant.Parent.Name ~= "RelicFire" then
			descendant.Lifetime = descendant:IsA("Trail") and 0 or NumberRange.new(0);
		elseif descendant:IsA("Explosion") then
			descendant.BlastPressure = 1;
			descendant.BlastRadius = 1;
		elseif descendant:IsA("Fire") or descendant:IsA("SpotLight") or descendant:IsA("Smoke") or descendant:IsA("Sparkles") then
			descendant.Enabled = false;
		elseif descendant:IsA("MeshPart") then
			descendant.Material = "Plastic";
			descendant.Reflectance = 0;
			descendant.TextureID = 10385902758728956;
		end;
	end;
	for _, child in pairs(lighting:GetChildren()) do
		if child:IsA("BlurEffect") or child:IsA("SunRaysEffect") or child:IsA("ColorCorrectionEffect") or child:IsA("BloomEffect")
			or child:IsA("DepthOfFieldEffect")
		then
			child.Enabled = false;
		end;
	end;
	wait(1);
	local map = workspace:WaitForChild("Map");
	local unloaded = game.ReplicatedStorage:WaitForChild("Unloaded");
	local smoothPlastic = Enum.Material.SmoothPlastic;
	map:GetDescendants();
	wait(0.5);
	local descendants = unloaded:GetDescendants();
	wait(0.5);
	local os_clock = os.clock;
	local _wait = task.wait;
	local isA = unloaded.IsA;
	local v20 = os_clock();
	local now = tick();
	local n7 = 0;
	local v21 = v20;
	for _, v22 in next, descendants, nil do
		if isA(v22, "BasePart") then
			v22.Material = smoothPlastic;
			n7 += 1;
			if os_clock() - v21 > 0.0083333333333333332 then
				_wait();
				_wait();
				v21 = os_clock();
			end;
		elseif v22:IsA("Texture") and not v22:GetAttribute("Offset") then
			v22:Destroy();
		end;
	end;
	for _, v22 in next, descendants, nil do
		if isA(v22, "BasePart") then
			v22.Material = smoothPlastic;
			n7 += 1;
			if os_clock() - v21 > 0.0083333333333333332 then
				_wait();
				_wait();
				v21 = os_clock();
			end;
		elseif v22:IsA("Texture") and not v22:GetAttribute("Offset") then
			v22:Destroy();
		end;
	end;
	game.Players.LocalPlayer.PlayerScripts.OptimizerClientActor:SendMessage("Optimize", true);
	print("Time taken to Fast Mode: ", tick() - now, os_clock() - v20);
end);
spawn(function()
	repeat
		wait();
	until game.Workspace:FindFirstChild("_WorldOrigin");
	workspace._WorldOrigin.DescendantAdded:Connect(function(descendant)
		if descendant:IsA("Part") or descendant:IsA("Union") or descendant:IsA("CornerWedgePart") or descendant:IsA("TrussPart") then
			descendant.Transparency = 1;
			descendant.Material = "Plastic";
			descendant.Reflectance = 0;
		end;
		if descendant:IsA("Decal") or descendant:IsA("Texture") and decalsyeeted then
			descendant.Transparency = 1;
		end;
		if (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail")) and descendant.Parent.Name ~= "RelicFire" then
			descendant.Enabled = false;
			descendant.Lifetime = descendant:IsA("Trail") and 0 or NumberRange.new(0);
		end;
		if descendant:IsA("Explosion") then
			descendant.Enabled = false;
			descendant.BlastPressure = 1;
			descendant.BlastRadius = 1;
		end;
		if descendant:IsA("Fire") or descendant:IsA("SpotLight") or descendant:IsA("Smoke") or descendant:IsA("Sparkles") then
			descendant.Enabled = false;
		end;
		if descendant:IsA("MeshPart") then
			descendant.Transparency = 1;
			descendant.Material = "Plastic";
			descendant.Reflectance = 0;
			descendant.TextureID = 10385902758728956;
		end;
	end);
end);
task.spawn(function()
	if not game.ReplicatedStorage:FindFirstChild("ReservedServer") then
		local v20 = http_request or request or syn and syn.request;
		local HttpService = game:GetService("HttpService");
		local flag6 = game.PlaceId == 0x108C7B1B7 or game.PlaceId == 0x47EEF8E0B979;
		local flag7 = game.PlaceId == 0x1BC052F13 or game.PlaceId == 0x5B0E61F51B91;
		local tbl8 = {};
		local fn21 = function(arg)
			local tbl9 = { 97, 154, 67, 241, 39, 188, 88, 13, 231, 51 };
			local str8 = "";
			for i, v21 in ipairs({
				{ 68, 226, 113, 156, 10, 216, 97, 244 },
				{ 30, 123, 192, 53, 146, 175, 77, 40 },
				{ 243, 96, 26, 135, 206, 57, 84 },
				{ 136, 45, 182, 65, 250, 115, 25, 204, 5 },
			}) do
				local n7 = (i + 4) * 41 % 256;
				for i2 = 1, #v21 do
					local v22 = tbl9[(i2 - 1) % #tbl9 + 1];
					str8 ..= string.char(bit32.bxor((bit32.bxor(v21[i2], v22) - n7 + 256) % 256, i2 * 23 % 256));
					n7 = (n7 + i2 + v22 + 17) % 256;
				end;
			end;
			local str9 = "";
			for i = 1, 16 do
				str9 ..= string.char(math.random(0, 255));
			end;
			for i = 1, 3 do
				local str10 = str8 .. string.char(48 + i);
				local str11 = str10 .. str9 .. str10:reverse() .. string.char(#str10 % 256, #str9 % 256);
				local n7 = (#str8 + #str9 + i * 37 + 91) % 256;
				local tbl10 = {};
				local n8 = 0;
				for i2 = 1, #arg do
					local n9 = (i2 - 1) % #str11 + 1;
					local n10 = (bit32.bxor(str11:byte(n9), n9 * 29 % 256) + n9 * 7 % 256) % 256;
					n8 = (n8 + n10 + i2 + i2 * 11 % 256) % 256;
					local n11 = (n10 + n8 + i2 * 17 + n10 * 3 % 256) % 256;
					local v21 = str9:byte((i2 + i - 2) % 16 + 1);
					n7 = (n7 + n11 + v21 + i2 + i) % 256;
					tbl10[i2] = string.char((bit32.bxor((bit32.bxor(arg:byte(i2), n11) + n7 + v21) % 256, (i2 * 31 + v21 + i * 9) % 256) + n11 * 5 % 256) % 256);
				end;
				arg = table.concat(tbl10);
			end;
			str9 ..= arg;
			local tbl10 = {};
			for i = 1, #str9, 3 do
				local v21, v22, v23 = str9:byte(i, i + 2);
				local n7 = v21 * 0x10000 + (v22 or 0) * 256 + (v23 or 0);
				for i2 = 1, 4 do
					local n8 = math.floor(n7 / 64 ^ (4 - i2)) % 64 + 1;
					local n9 = #tbl10 + 1;
					if i2 ~= 3 or v22 then
						if i2 == 4 and not v23 then
							tbl10[n9] = "=";
						else
							tbl10[n9] = ("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"):sub(n8, n8);
						end;
						continue;
					end;
					tbl10[n9] = "=";
				end;
			end;
			return "BananaCat-" .. table.concat(tbl10);
		end;
		local fn22 = function(arg, arg2)
			if not arg2 then
				tbl8[arg] = nil;
			elseif not (tbl8[arg] == arg2 or game.Players.MaxPlayers <= game.Players.NumPlayers) then
				tbl8[arg] = arg2;
				pcall(function()
					local tbl9 = {
						Url = "https://raw.banana-hub.xyz/api/data",
						Method = "POST",
						Headers = { ["Content-Type"] = "application/json", Authorization = getgenv().Key },
					};
					local jsonEncode = HttpService.JSONEncode;
					local tbl10 = {
						name = arg2,
						jobid = fn21(game.JobId),
						Players = game.Players.NumPlayers,
						placeid = game.PlaceId,
						distance = arg2 == "Mirage" and math.floor(((workspace.Map.MysticIsland:GetPivot().Position - Vector3.new(-16204, 9, 479)) * Vector3.new(1, 0, 1)).Magnitude / 10) or nil,
						sea = (arg == "Haki" or arg == "Near4Hours") and (flag6 and 2 or 3) or nil,
					};
					local n7;
					if arg2 == "FullMoon" then
						n7 = game.Lighting.ClockTime >= 12 and game.Lighting.ClockTime < 18 and math.ceil(18 - game.Lighting.ClockTime) or 0;
					else
						n7 = nil;
					end;
					tbl10.fullmoonin = n7;
					tbl10.fullmoonendsin = arg2 == "FullMoon" and math.ceil((5 - game.Lighting.ClockTime) % 24) or nil;
					tbl9.Body = jsonEncode(HttpService, tbl10);
					v20(tbl9);
				end);
			end;
		end;
		local fn23 = function(arg)
			return arg:FindFirstChild("Humanoid") and arg.Humanoid.Health > 0 and (arg:FindFirstChild("HumanoidRootPart"));
		end;
		local fn24 = function(arg)
			for _, v21 in ipairs({ workspace.Enemies, game.ReplicatedStorage }) do
				for _, v22 in ipairs(v21:GetChildren()) do
					if v22.Name ~= arg then continue; end;
					if fn23(v22) then return true; end;
				end;
			end;
		end;
		local fn25 = function()
			for _, v21 in ipairs({ workspace.Enemies, game.ReplicatedStorage }) do
				for _, v22 in ipairs(v21:GetChildren()) do
					if v22:IsA("Model") and v22.Name ~= "Oni2" and v22.Name ~= "Jack o' Lantern"
						and v22.Name ~= "Pumpkin Snowman"
					then
						if v22.Name:find("Boss") then continue; end;
						if v22.Name:find("Friend") then continue; end;
						if v22.Name:find("Wraith") then continue; end;
						if v22.Name ~= "rip_indra True Form" and fn23(v22)
							and (v22.HumanoidRootPart.Position - Vector3.new(-5543, 313, -2964)).Magnitude < 1000
						then
							return true;
						end;
					end;
				end;
			end;
		end;
		task.spawn(function()
			while (flag6 or flag7) and task.wait(20) do
				pcall(function()
					local response = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ColorsDealer", "1", true);
					local flag8 = type(response) == "string" and response:gsub("%d+", ""):gsub("%s+$", "");
					fn22("Haki", table.find({ "Winter Sky", "Pure Red", "Snow White" }, flag8) and flag8);
					if flag6 then
						local response2 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1");
						local flag9 = type(response2) == "string";
						if flag9 then
							fn22("Sword", response2);
						else
							fn22("Sword", flag9);
						end;
					end;
				end);
			end;
		end);
		local v21;
		while task.wait(10) do
			pcall(function()
				for k, v22 in pairs({
					["rip_indra True Form"] = "Rip Indra",
					["Dough King"] = "Dough King",
					Darkbeard = "Darkbeard",
					["Cursed Captain"] = "Cursed Captain",
					["Soul Reaper"] = "Soul Reaper",
					["Cake Queen"] = "Cake Queen",
					["Cake Prince"] = "Cake Prince",
					["Tyrant of the Skies"] = "Tyrant of the Skies",
				}) do
					fn22(v22, fn24(k) and v22);
				end;
				if fn25() then
					v21 = os.clock();
				end;
				fn22("Raid Castle", v21 and os.clock() - v21 < 30 and "Raid Castle");
				if flag7 then
					fn22("Mirage", workspace.Map:FindFirstChild("MysticIsland") and "Mirage");
					local clockTime = game.Lighting.ClockTime;
					local sky = game.Lighting:FindFirstChild("Sky");
					local sky2 = game.Lighting:GetAttribute("MoonPhase") == 5;
					if sky2 then
						if sky then
							sky2 = sky.MoonTextureId:find("9709149431");
							if sky2 then
								if clockTime >= 12 then
									sky2 = "FullMoon";
								else
									sky2 = clockTime < 5 and "FullMoon";
								end;
							end;
						else
							sky2 = sky;
						end;
					end;
					fn22("FullMoon", sky2);
				end;
				if flag6 or flag7 then
					local v22 = math.huge;
					for _, child in ipairs(workspace._WorldOrigin.Locations:GetChildren()) do
						v22 = math.min(v22, child:GetAttribute("TimeIn") or math.huge);
					end;
					local n7 = workspace:GetServerTimeNow() - v22;
					fn22("Near4Hours", n7 > 0 and 14400 - n7 % 14400 <= 1800 and "Near4Hours");
				end;
			end);
		end;
	end;
end);
return true;
