function __vbm_mat4inverse(outmat4, msrc) {
    // Source MESA GLu library: https://www.mesa3d.org/
    
    var d;	// Determinant
    outmat4[@ 0] = msrc[ 5]*msrc[10]*msrc[15]-msrc[ 5]*msrc[11]*msrc[14]-msrc[ 9]*msrc[ 6]*msrc[15]+msrc[ 9]*msrc[ 7]*msrc[14]+msrc[13]*msrc[ 6]*msrc[11]-msrc[13]*msrc[ 7]*msrc[10];
    outmat4[@ 4] =-msrc[ 4]*msrc[10]*msrc[15]+msrc[ 4]*msrc[11]*msrc[14]+msrc[ 8]*msrc[ 6]*msrc[15]-msrc[ 8]*msrc[ 7]*msrc[14]-msrc[12]*msrc[ 6]*msrc[11]+msrc[12]*msrc[ 7]*msrc[10];
    outmat4[@ 8] = msrc[ 4]*msrc[ 9]*msrc[15]-msrc[ 4]*msrc[11]*msrc[13]-msrc[ 8]*msrc[ 5]*msrc[15]+msrc[ 8]*msrc[ 7]*msrc[13]+msrc[12]*msrc[ 5]*msrc[11]-msrc[12]*msrc[ 7]*msrc[ 9];
    outmat4[@12] =-msrc[ 4]*msrc[ 9]*msrc[14]+msrc[ 4]*msrc[10]*msrc[13]+msrc[ 8]*msrc[ 5]*msrc[14]-msrc[ 8]*msrc[ 6]*msrc[13]-msrc[12]*msrc[ 5]*msrc[10]+msrc[12]*msrc[ 6]*msrc[ 9];
    outmat4[@ 1] =-msrc[ 1]*msrc[10]*msrc[15]+msrc[ 1]*msrc[11]*msrc[14]+msrc[ 9]*msrc[ 2]*msrc[15]-msrc[ 9]*msrc[ 3]*msrc[14]-msrc[13]*msrc[ 2]*msrc[11]+msrc[13]*msrc[ 3]*msrc[10];
    outmat4[@ 5] = msrc[ 0]*msrc[10]*msrc[15]-msrc[ 0]*msrc[11]*msrc[14]-msrc[ 8]*msrc[ 2]*msrc[15]+msrc[ 8]*msrc[ 3]*msrc[14]+msrc[12]*msrc[ 2]*msrc[11]-msrc[12]*msrc[ 3]*msrc[10];
    outmat4[@ 9] =-msrc[ 0]*msrc[ 9]*msrc[15]+msrc[ 0]*msrc[11]*msrc[13]+msrc[ 8]*msrc[ 1]*msrc[15]-msrc[ 8]*msrc[ 3]*msrc[13]-msrc[12]*msrc[ 1]*msrc[11]+msrc[12]*msrc[ 3]*msrc[ 9];
    outmat4[@13] = msrc[ 0]*msrc[ 9]*msrc[14]-msrc[ 0]*msrc[10]*msrc[13]-msrc[ 8]*msrc[ 1]*msrc[14]+msrc[ 8]*msrc[ 2]*msrc[13]+msrc[12]*msrc[ 1]*msrc[10]-msrc[12]*msrc[ 2]*msrc[ 9];
    outmat4[@ 2] = msrc[ 1]*msrc[ 6]*msrc[15]-msrc[ 1]*msrc[ 7]*msrc[14]-msrc[ 5]*msrc[ 2]*msrc[15]+msrc[ 5]*msrc[ 3]*msrc[14]+msrc[13]*msrc[ 2]*msrc[ 7]-msrc[13]*msrc[ 3]*msrc[ 6];
    outmat4[@ 6] =-msrc[ 0]*msrc[ 6]*msrc[15]+msrc[ 0]*msrc[ 7]*msrc[14]+msrc[ 4]*msrc[ 2]*msrc[15]-msrc[ 4]*msrc[ 3]*msrc[14]-msrc[12]*msrc[ 2]*msrc[ 7]+msrc[12]*msrc[ 3]*msrc[ 6];
    outmat4[@10] = msrc[ 0]*msrc[ 5]*msrc[15]-msrc[ 0]*msrc[ 7]*msrc[13]-msrc[ 4]*msrc[ 1]*msrc[15]+msrc[ 4]*msrc[ 3]*msrc[13]+msrc[12]*msrc[ 1]*msrc[ 7]-msrc[12]*msrc[ 3]*msrc[ 5];
    outmat4[@14] =-msrc[ 0]*msrc[ 5]*msrc[14]+msrc[ 0]*msrc[ 6]*msrc[13]+msrc[ 4]*msrc[ 1]*msrc[14]-msrc[ 4]*msrc[ 2]*msrc[13]-msrc[12]*msrc[ 1]*msrc[ 6]+msrc[12]*msrc[ 2]*msrc[ 5];
    outmat4[@ 3] =-msrc[ 1]*msrc[ 6]*msrc[11]+msrc[ 1]*msrc[ 7]*msrc[10]+msrc[ 5]*msrc[ 2]*msrc[11]-msrc[ 5]*msrc[ 3]*msrc[10]-msrc[ 9]*msrc[ 2]*msrc[ 7]+msrc[ 9]*msrc[ 3]*msrc[ 6];
    outmat4[@ 7] = msrc[ 0]*msrc[ 6]*msrc[11]-msrc[ 0]*msrc[ 7]*msrc[10]-msrc[ 4]*msrc[ 2]*msrc[11]+msrc[ 4]*msrc[ 3]*msrc[10]+msrc[ 8]*msrc[ 2]*msrc[ 7]-msrc[ 8]*msrc[ 3]*msrc[ 6];
    outmat4[@11] =-msrc[ 0]*msrc[ 5]*msrc[11]+msrc[ 0]*msrc[ 7]*msrc[ 9]+msrc[ 4]*msrc[ 1]*msrc[11]-msrc[ 4]*msrc[ 3]*msrc[ 9]-msrc[ 8]*msrc[ 1]*msrc[ 7]+msrc[ 8]*msrc[ 3]*msrc[ 5];
    outmat4[@15] = msrc[ 0]*msrc[ 5]*msrc[10]-msrc[ 0]*msrc[ 6]*msrc[ 9]-msrc[ 4]*msrc[ 1]*msrc[10]+msrc[ 4]*msrc[ 2]*msrc[ 9]+msrc[ 8]*msrc[ 1]*msrc[ 6]-msrc[ 8]*msrc[ 2]*msrc[ 5];

    d = 1.0 / (msrc[0] * outmat4[0] + msrc[1] * outmat4[4] + msrc[2] * outmat4[8] + msrc[3] * outmat4[12] + 0.00001);	// Assumes determinant > 0. Error otherwise
    outmat4[@ 0] = outmat4[ 0] * d; outmat4[@ 1] = outmat4[ 1] * d; outmat4[@ 2] = outmat4[ 2] * d; outmat4[@ 3] = outmat4[ 3] * d;
    outmat4[@ 4] = outmat4[ 4] * d; outmat4[@ 5] = outmat4[ 5] * d; outmat4[@ 6] = outmat4[ 6] * d; outmat4[@ 7] = outmat4[ 7] * d;
    outmat4[@ 8] = outmat4[ 8] * d; outmat4[@ 9] = outmat4[ 9] * d; outmat4[@10] = outmat4[10] * d; outmat4[@11] = outmat4[11] * d;
    outmat4[@12] = outmat4[12] * d; outmat4[@13] = outmat4[13] * d; outmat4[@14] = outmat4[14] * d; outmat4[@15] = outmat4[15] * d;
}

function Q_rsqrt(number)
{
    // https://en.wikipedia.org/wiki/Fast_inverse_square_root
	var i;
	var x2, yy;
	var threehalfs = 1.5;
    
    var b = buffer_create(4, buffer_fixed, 4);

	x2 = number * 0.5;
	yy = number;
    
    buffer_poke(b, 0, buffer_f32, yy);
    
	i  = buffer_peek(b, 0, buffer_s32);         // evil floating point bit level hacking
	i  = 0x5f3759df - ( i >> 1 );               // what the fuck?
    
    buffer_poke(b, 0, buffer_s32, i);
    
	yy  = buffer_peek(b, 0, buffer_f32);
	yy  = yy * ( threehalfs - ( x2 * yy * yy ) );   // 1st iteration
//	y  = y * ( threehalfs - ( x2 * y * y ) );   // 2nd iteration, this can be removed

    buffer_delete(b);

	return yy;
}

function Q_rsqrt_optimizedforgamemaker(number)
{
	var i;
	var x2;
	#macro qrsqrt_threehalfs 1.5
    
    static b = buffer_create(4, buffer_fixed, 4);

	x2 = number / 2;
    
    buffer_poke(b, 0, buffer_f32, number);
    
	i  = 0x5f3759df - (buffer_peek(b, 0, buffer_s32) >> 1);
    
    buffer_poke(b, 0, buffer_s32, i);
    
	number  = buffer_peek(b, 0, buffer_f32);
	number  = number * ( qrsqrt_threehalfs - ( x2 * sqr(number) ) );

	return number;
}

function normal_rsqrt(number) {
    return 1 / sqrt(number);
}

function possiblyFail() {
    if (random(1) < 0.5) {
        throw "oops";
    }
    return "good value";
}
function possiblyFailControl() {
    return "good value";
}
function possiblyFailErrorCode() {
    if (random(1) < 0.5) {
        return undefined;
    }
    return 12345;
}

function bufferInit() {
    bufferTest = buffer_create(100_000, buffer_grow, 1);
    repeat (100_000) {
        buffer_write(bufferTest, buffer_u8, 10);
    }
    buffer_seek(bufferTest, buffer_seek_start, 0);
}

function bufferInitFast() {
    bufferTest = buffer_create(100_000, buffer_fast, 1);
    repeat (100_000) {
        buffer_write(bufferTest, buffer_u8, 10);
    }
    buffer_seek(bufferTest, buffer_seek_start, 0);
}

function bufferInitNonPadded() {
    bufferTest = buffer_create(100_000, buffer_grow, 1);
    
    var i = 0;
    var address = 0;
    repeat (100_000) {
        if (i % 2 == 0) {
            buffer_poke(bufferTest, address, buffer_u16, 10);
            address += ByteSize.buffer_u16;
        } else {
            buffer_poke(bufferTest, address, buffer_u64, 10);
            address += ByteSize.buffer_u64;
        }
        
        i++;
    }
}

function bufferInitPadded() {
    bufferTest = buffer_create(100_000, buffer_grow, 1);
    
    var i = 0;
    var address = 0;
    repeat (100_000) {
        if (i % 2 == 0) {
            buffer_poke(bufferTest, address, buffer_u32, 10);
            address += ByteSize.buffer_u64;
        } else {
            buffer_poke(bufferTest, address, buffer_u64, 10);
            address += ByteSize.buffer_u64;
        }
        
        i++;
    }
}

#macro ENTRIES_NUMBER 1024

enum ByteSize {
    buffer_u16 = 2,
    buffer_u32 = 4,
    buffer_u64 = 8,
}

Benchmarks = [
    #region try catch
    
    new Benchmark("try catch", [
        new TestCase("normal code", function(iterations) {
            var n = 0;
            var m = 1;
            repeat (iterations) {
                n += log2(m);
            }
        }), new TestCase("try (in this stack frame)", function(iterations) {
            var n = 0;
            var m = 0;
            repeat (iterations) {
                try {
                    n += log2(m);
                } catch (e) { }
            }
        }),
        new TestCase("try (caught sometimes)", function(iterations) {
            repeat (iterations) {
                try {
                   possiblyFail();
                } catch (err) { }
            }
        }), new TestCase("using error codes instead", function(iterations) {
            repeat (iterations) {
                var status = possiblyFailErrorCode();
                
                // this part will be optimzied out by the gm compiler, just play along
                if (status == undefined) {
                    // assume some error has happened...
                }
            }
        }), new TestCase("control group", function(iterations) {
            repeat (iterations) {
                possiblyFailControl();
            }
        })
    ]),
    
    #endregion
    
    #region hash functions
    new Benchmark("Hash functions (string)", [
        new TestCase("md5", function(iterations) {
            var str = string_repeat("ABC", 1000);
            repeat (iterations) {
                md5_string_unicode(str);
            }
        }), new TestCase("sha1", function(iterations) {
            var str = string_repeat("ABC", 1000);
            repeat (iterations) {
                sha1_string_unicode(str);
            }
        })
    ]),
    #endregion
    
    new Benchmark("bitwise and bittomfoolery", [
        new TestCase("n / 16", function(iterations) {
            var n = 1000;
            repeat (iterations) {
                var result = n / 16;
            }
        }),
        new TestCase("n div 16", function(iterations) {
            var n = 1000;
            repeat (iterations) {
                var result = n div 16;
            }
        }),
        new TestCase("int(n) div 16", function(iterations) {
            var n = int64(1000);
            repeat (iterations) {
                var result = n / 16;
            }
        }),
        new TestCase("n >> 4", function(iterations) {
            var n = 1000;
            repeat (iterations) {
                var result = n >> 4;
            }
        }),
        new TestCase("int64(n) >> 4", function(iterations) {
            var n = int64(1000);
            repeat (iterations) {
                var result = n >> 4;
            }
        })
    ]),
    
    new Benchmark("Hash functions (file vs file with extra steps)", [
        new TestCase("md5", function(iterations) {
            repeat (iterations) {
                md5_file("file.txt");
            }
        }), new TestCase("md5 with extra steps", function(iterations) {
            repeat (iterations) {
                var b = buffer_load("file.txt");
                buffer_md5(b, 0, buffer_get_size(b));
                buffer_delete(b);
            }
        }),
        new TestCase("sha1", function(iterations) {
            repeat (iterations) {
                sha1_file("file.txt");
            }
        }), new TestCase("sha1 with extra steps", function(iterations) {
            repeat (iterations) {
                var b = buffer_load("file.txt");
                buffer_sha1(b, 0, buffer_get_size(b));
                buffer_delete(b);
            }
        })
    ]),
    
    new Benchmark("Hash functions (buffer)", [
        new TestCase("md5", function(iterations) {
            var str = string_repeat("ABC", 1000);
            var buffer = buffer_create(3100, buffer_fixed, 1);
            buffer_write(buffer, buffer_text, str);
            repeat (iterations) {
                buffer_md5(buffer, 0, 3100);
            }
            buffer_delete(buffer);
        }), new TestCase("sha1", function(iterations) {
            var str = string_repeat("ABC", 1000);
            var buffer = buffer_create(3100, buffer_fixed, 1);
            buffer_write(buffer, buffer_text, str);
            repeat (iterations) {
                buffer_sha1(buffer, 0, 3100);
            }
            buffer_delete(buffer);
        }), new TestCase("crc32", function(iterations) {
            var str = string_repeat("ABC", 1000);
            var buffer = buffer_create(4000, buffer_fixed, 1);
            buffer_write(buffer, buffer_text, str);
            repeat (iterations) {
                buffer_crc32(buffer, 0, 4000);
            }
            buffer_delete(buffer);
        })
    ]),
    #endregion
    
    #region quake square root
    new Benchmark("Fast inverse square root", [
        new TestCase("Q_rsqrt", function(iterations) {
            repeat (iterations) {
                Q_rsqrt(0.5);
            }
        }), new TestCase("Q_rsqrt optimized for gm", function(iterations) {
            repeat (iterations) {
                Q_rsqrt_optimizedforgamemaker(0.5);
            }
        }), new TestCase("1 / sqrt(n)", function(iterations) {
            repeat (iterations) {
                normal_rsqrt(0.5);
            }
        })
    ]),
    #endregion
    
    #region math functions
    new Benchmark("Math Functions", [
        new TestCase("Multiplication", function(iterations) {
            var a = 1.23;
            var b = 4.56;
            repeat (iterations) {
                var result = a * b;
            }
        }),
        new TestCase("Division", function(iterations) {
            var a = 1.23;
            var b = 4.56;
            repeat (iterations) {
                var result = a / b;
            }
        }),
        new TestCase("Sine", function(iterations) {
            var a = 1.23;
            repeat (iterations) {
                var result = sin(a);
            }
        }),
        new TestCase("Sqare", function(iterations) {
            var a = 1.23;
            repeat (iterations) {
                var result = sqr(a);
            }
        }),
        new TestCase("Square root", function(iterations) {
            var a = 1.23;
            repeat (iterations) {
                var result = sqrt(a);
            }
        })
    ]),
    #endregion
    
    #region arrays and queues
    new Benchmark("Matrix inverse", [
        new TestCase("built-in", function(iterations) {
            var M = matrix_build_identity();
            repeat (iterations) {
                var inv = matrix_inverse(M);
            }
        }), new TestCase("manually", function(iterations) {
            var M = matrix_build_identity();
            var out = array_create(16);
            repeat (iterations) {
                __vbm_mat4inverse(M, out);
            }
        })
    ]),
    #endregion
    
    #region buffer access
    new Benchmark("Buffer Access", [
        new TestCase("array read", function(iterations) {
            var i = 0;
            repeat (iterations) {
                var n = arrayTest[i++];
            }
        }),
        new TestCase("array write", function(iterations) {
            var i = 0;
            repeat (iterations) {
                arrayTest[i++] = 10;
            }
        }),
        
        new TestCase("buffer_read", function(iterations) {
            var i = 0;
            repeat (iterations) {
                buffer_read(bufferTest, buffer_u8);
                i++;
            }
            buffer_seek(bufferTest, buffer_seek_start, 0);
        }, bufferInit),
        new TestCase("buffer_write", function(iterations) {
            var i = 0;
            repeat (iterations) {
                buffer_write(bufferTest, buffer_u8, 10);
                i++;
            }
            buffer_seek(bufferTest, buffer_seek_start, 0);
        }, bufferInit),
        new TestCase("buffer_peek", function(iterations) {
            var i = 0;
            repeat (iterations) {
                buffer_peek(bufferTest, i++, buffer_u8);
            }
        }, bufferInit),
        new TestCase("buffer_poke", function(iterations) {
            var i = 0;
            repeat (iterations) {
                buffer_poke(bufferTest, i++, buffer_u8, 10);
            }
        }, bufferInit),
        
        new TestCase("buffer_read fast", function(iterations) {
            var i = 0;
            repeat (iterations) {
                buffer_read(bufferTest, buffer_u8);
                i++;
            }
            buffer_seek(bufferTest, buffer_seek_start, 0);
        }, bufferInitFast),
        new TestCase("buffer_write fast", function(iterations) {
            var i = 0;
            repeat (iterations) {
                buffer_write(bufferTest, buffer_u8, 10);
                i++;
            }
            buffer_seek(bufferTest, buffer_seek_start, 0);
        }, bufferInitFast),
        new TestCase("buffer_peek fast", function(iterations) {
            var i = 0;
            repeat (iterations) {
                buffer_peek(bufferTest, i++, buffer_u8);
            }
        }, bufferInitFast),
        new TestCase("buffer_poke fast", function(iterations) {
            var i = 0;
            repeat (iterations) {
                buffer_poke(bufferTest, i++, buffer_u8, 10);
            }
            buffer_seek(bufferTest, buffer_seek_start, 0);
        }, bufferInitFast),
        
        new TestCase("list read", function(iterations) {
            var i = 0;
            repeat (iterations) {
                var n = listTest[| i++];
            }
        }),
        new TestCase("list write", function(iterations) {
            var i = 0;
            repeat (iterations) {
                listTest[| i++] = 10;
            }
        }),
    ]),
    #endregion
    
    #region dot products
    new Benchmark("Dot Products", [
        new TestCase("2D, manually", function(iterations) {
            var x1 = 1;
            var y1 = 2;
            var x2 = 3;
            var y2 = 4;
            repeat (iterations) {
                var result = x1 * x2 + y1 * y2;
            }
        }),
        new TestCase("2D, runtime", function(iterations) {
            var x1 = 1;
            var y1 = 2;
            var x2 = 3;
            var y2 = 4;
            repeat (iterations) {
                var result = dot_product(x1, y1, x2, y2);
            }
        }),
        new TestCase("2D, custom", function(iterations) {
            var x1 = 1;
            var y1 = 2;
            var x2 = 3;
            var y2 = 4;
            repeat (iterations) {
                var result = dot_product_custom(x1, y1, x2, y2);
            }
        }),
        new TestCase("3D, manually", function(iterations) {
            var x1 = 1;
            var y1 = 2;
            var z1 = 3;
            var x2 = 4;
            var y2 = 5;
            var z2 = 6;
            repeat (iterations) {
                var result = x1 * x2 + y1 * y2 + z1 * z2;
            }
        }),
        new TestCase("3D, runtime", function(iterations) {
            var x1 = 1;
            var y1 = 2;
            var z1 = 3;
            var x2 = 4;
            var y2 = 5;
            var z2 = 6;
            repeat (iterations) {
                var result = dot_product_3d(x1, y1, z1, x2, y2, z2);
            }
        }),
        new TestCase("3D, custom", function(iterations) {
            var x1 = 1;
            var y1 = 2;
            var z1 = 3;
            var x2 = 4;
            var y2 = 5;
            var z2 = 6;
            repeat (iterations) {
                var result = dot_product_3d_custom(x1, y1, z1, x2, y2, z2);
            }
        })
    ]),
    #endregion

    #region method types
    new Benchmark("Method Types", [
        new TestCase("Static", function(iterations) {
            var t = new (function() constructor {
                static m = function() {
                };
            })();
            
            repeat (iterations) {
                t.m();
            }
        }),
        new TestCase("Non-Static", function(iterations) {
            var t = new (function() constructor {
                self.m = function() {
                };
            })();
            
            repeat (iterations) {
                t.m();
            }
        })
    ]),
    #endregion
    
    #region loop iterations
    new Benchmark("Fast Loops", [
        new TestCase("for over array size", function(iterations) {
            var test_array = self.test_array;
            for (var i = 0; i < array_length(test_array); i++) {
                var val = test_array[i];
            }
        }, function(iterations) {
            self.test_array = array_create(iterations);
        }),
        
        new TestCase("for over cached array size", function(iterations) {
            var test_array = self.test_array;
            for (var i = 0, n = array_length(test_array); i < n; i++) {
                var val = test_array[i];
            }
        }, function(iterations) {
            self.test_array = array_create(iterations);
        }),
        
        new TestCase("repeat over array", function(iterations) {
            var test_array = self.test_array;
            var i = 0;
            repeat (array_length(test_array)) {
                var val = test_array[i];
                i++;
            }
        }, function(iterations) {
            self.test_array = array_create(iterations);
        }),
        
        new TestCase("while over array", function(iterations) {
            var test_array = self.test_array;
            var i = 0;
            while (i < array_length(test_array)) {
                var val = test_array[i];
                i++;
            }
        }, function(iterations) {
            self.test_array = array_create(iterations);
        }),
        
        new TestCase("while over cached array size", function(iterations) {
            var test_array = self.test_array;
            var i = 0;
            var n = array_length(test_array);
            while (i < n) {
                var val = test_array[i];
                i++;
            }
        }, function(iterations) {
            self.test_array = array_create(iterations);
        })
    ]),
    #endregion
    
    #region variable access
    new Benchmark("Variable access", [
        new TestCase("dot operator", function(iterations) {
            var struct = { x: 0 };
            repeat (iterations) {
                var val = struct.x;
            }
        }),
        new TestCase("struct accessor", function(iterations) {
            var struct = { x: 0 };
            repeat (iterations) {
                var val = struct[$ "x"];
            }
        }), new TestCase("variable hash", function(iterations) {
            var struct = { x: 0 };
            var hash = variable_get_hash("x");
            repeat (iterations) {
                var val = struct_get_from_hash(struct, hash);
            }
        }), new TestCase("local", function(iterations) {
            var local = 0;
            repeat (iterations) {
                var val = local;
            }
        }), new TestCase("with (inside loop)", function(iterations) {
			var struct = { x: 0 };
			repeat(iterations) {
				with(struct) {
					var val = x;
				}
			}
		}), new TestCase("with (wrapped around loop)", function(iterations) {
			var struct = { x: 0 };
			with(struct) {
				repeat(iterations) {
					var val = x;
				}
			}
		})
    ]),
    #endregion
    
    #region matrix math
    new Benchmark("Matrix by vector", [
        new TestCase("matrix_transform_vertex", function(iterations) {
            var matrix = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
            var xx = 1;
            var yy = 2;
            var zz = 3;
            var ww = 4;
            repeat (iterations) {
                var value = matrix_transform_vertex(matrix, xx, yy, zz, ww);
            }
        }),
        new TestCase("doing it yourself", function(iterations) {
            var matrix = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
            var xx = 1;
            var yy = 2;
            var zz = 3;
            var ww = 4;
            repeat (iterations) {
                var value = [
                    matrix[0] * xx + matrix[4] * yy + matrix[8] * zz + matrix[12] * ww,
                    matrix[1] * xx + matrix[5] * yy + matrix[9] * zz + matrix[13] * ww,
                    matrix[2] * xx + matrix[6] * yy + matrix[10] * zz + matrix[14] * ww,
                    matrix[3] * xx + matrix[7] * yy + matrix[11] * zz + matrix[15] * ww
                ];
            }
        })
    ]),
    #endregion
    #region Struct vec2s vs two floats in a trench coat
    new Benchmark("3D Vector allocation", [
        new TestCase("Struct", function(iterations) {
            repeat (iterations) {
                var vector = new Vector3(100, 100, 100);
            }
        }),
        new TestCase("Array", function(iterations) {
            repeat (iterations) {
                var vector = avec3(100, 200, 300);
            }
        }),
/*
        new TestCase("C++", function(iterations) {
            repeat (iterations) {
                var vector = v3_create(100, 100, 100);
            }
        })*/
    ]),
    new Benchmark("3D Vector addition", [
        new TestCase("Struct", function(iterations) {
            var a = new Vector3(100, 100, 300);
            var b = new Vector3(200, 200, 300);
            repeat (iterations) {
                var result = a.Add(b);
            }
        }),
        new TestCase("Array", function(iterations) {
            var a = avec3(100, 200, 300);
            var b = avec3(100, 200, 300);
            repeat (iterations) {
                var result = avec2_add(a, b);
            }
        }),
/*        new TestCase("C++", function(iterations) {
            var a = v3_create(100, 200, 300);
            var b = v3_create(100, 200, 300);
            repeat (iterations) {
                var result = v3_add(a, b);
            }
        })*/
    ]),
    new Benchmark("3D Vector dot product", [
        new TestCase("Struct", function(iterations) {
            var a = new Vector3(100, 100, 300);
            var b = new Vector3(200, 200, 300);
            repeat (iterations) {
                var result = a.Dot(b);
            }
        }),
        new TestCase("Array", function(iterations) {
            var a = avec3(100, 100, 300);
            var b = avec3(200, 200, 300);
            repeat (iterations) {
                var result = avec2_dot(a, b);
            }
        }),
/*        new TestCase("C++", function(iterations) {
            var a = v3_create(100, 100, 300);
            var b = v3_create(200, 200, 300);
            repeat (iterations) {
                var result = v3_dot(a, b);
            }
        })*/
    ]),
    #endregion
    #region Variable access
    new Benchmark("Variable access", [
        new TestCase("Global", function(iterations) {
            global.some_value = 100;
            repeat (iterations) {
                var result = global.some_value;
            }
        }),
        new TestCase("Instance", function(iterations) {
            self.some_value = 100;
            repeat (iterations) {
                var result = self.some_value;
            }
        }),
        new TestCase("Local", function(iterations) {
            var some_value = 100;
            repeat (iterations) {
                var result = some_value;
            }
        })
    ])
    #endregion
];

var BenchmarksCustom = [
    #region matrix math
    new Benchmark("matrix_transform_vertex", [
        new TestCase("matrix_transform_vertex 3D", function(iterations) {
            var matrix = matrix_build_identity();
            var xx = 100;
            var yy = 200;
            var zz = 300;
            repeat (iterations) {
                var value = matrix_transform_vertex(matrix, xx, yy, zz);
            }
        }),
        new TestCase("matrix_transform_vertex 4D", function(iterations) {
            var matrix = matrix_build_identity();
            var xx = 100;
            var yy = 200;
            var zz = 300;
            var ww = 400;
            repeat (iterations) {
                var value = matrix_transform_vertex(matrix, xx, yy, zz, ww);
            }
        }),
        new TestCase("matrix_transform_vertex array 3D", function(iterations) {
            var matrix = matrix_build_identity();
            var xx = 100;
            var yy = 200;
            var zz = 300;
            var value = array_create(4);
            repeat (iterations) {
                matrix_transform_vertex(matrix, xx, yy, zz, , value);
            }
        }),
        new TestCase("matrix_transform_vertex array 4D", function(iterations) {
            var matrix = matrix_build_identity();
            var xx = 100;
            var yy = 200;
            var zz = 300;
            var ww = 400;
            var value = array_create(4);
            repeat (iterations) {
                matrix_transform_vertex(matrix, xx, yy, zz, ww, value);
            }
        }),
    ]),
    #endregion
    
    #region Array values adding
    
    new Benchmark("Array values adding", [
        new TestCase("Array push", function(iterations) {
            var arr = [];
            var i = -1;
            repeat (iterations) {
                i++;
                array_push(arr, 123456);
            }
        }),
        new TestCase("Array on index", function(iterations) {
            var arr = [];
            var i = -1;
            repeat (iterations) {
                i++;
                arr[i] = 123456;
            }
        }),
        new TestCase("Array pre-allocated", function(iterations) {
            var arr = array_create(iterations);
            var i = -1;
            repeat (iterations) {
                i++;
                arr[i] = 123456;
            }
        })
    ]),
    
    #endregion
    
    #region buffer clear
    
    new Benchmark("Buffer clear", [
        new TestCase("With 1 byte", function(iterations) {
            repeat (iterations) {
                buffer_fill(bufferTest, 0, buffer_u8, 0, 100_000);
            }
        }, bufferInit),
        new TestCase("With 2 bytes", function(iterations) {
            repeat (iterations) {
                buffer_fill(bufferTest, 0, buffer_u16, 0, 100_000);
            }
        }, bufferInit),
        new TestCase("With 4 bytes", function(iterations) {
            repeat (iterations) {
                buffer_fill(bufferTest, 0, buffer_u32, 0, 100_000);
            }
        }, bufferInit),
        new TestCase("With 8 bytes", function(iterations) {
            repeat (iterations) {
                buffer_fill(bufferTest, 0, buffer_u64, 0, 100_000);
            }
        }, bufferInit),
        new TestCase("Resize", function(iterations) {
            repeat (iterations) {
                buffer_resize(bufferTest, 0);
                buffer_resize(bufferTest, 100_000);
            }
        }, bufferInit),
        new TestCase("Recreate", function(iterations) {
            repeat (iterations) {
                buffer_delete(bufferTest);
                bufferTest = buffer_create(100_000, buffer_grow, 1);
            }
        }),
    ]),
    
    #endregion
    
    #region matrix multiplication
    
    new Benchmark("Matrix multiplication", [
        new TestCase("Allocating new array", function(iterations) {
            var matrix1 = matrix_build_identity();
            var matrix2 = matrix_build_lookat(0, 0, 0, 1, 1, 1, 0, 1, 0);
            var matrix3 = matrix_build_projection_ortho(256, 256, -256, 256);
            var matrix4 = matrix_build_projection_perspective(256, 256, -256, 256);
            var matrix5 = matrix_build_projection_perspective_fov(45, 1, -256, 256);
            repeat (iterations) {
                matrix1 = matrix_multiply(matrix1, matrix2);
                matrix1 = matrix_multiply(matrix1, matrix3);
                matrix1 = matrix_multiply(matrix1, matrix4);
                matrix1 = matrix_multiply(matrix1, matrix5);
            }
        }),
        new TestCase("Reusing old array", function(iterations) {
            var matrix1 = matrix_build_identity();
            var matrix2 = matrix_build_lookat(0, 0, 0, 1, 1, 1, 0, 1, 0);
            var matrix3 = matrix_build_projection_ortho(256, 256, -256, 256);
            var matrix4 = matrix_build_projection_perspective(256, 256, -256, 256);
            var matrix5 = matrix_build_projection_perspective_fov(45, 1, -256, 256);
            repeat (iterations) {
                matrix_multiply(matrix1, matrix2, matrix1);
                matrix_multiply(matrix1, matrix3, matrix1);
                matrix_multiply(matrix1, matrix4, matrix1);
                matrix_multiply(matrix1, matrix5, matrix1);
            }
        }),
        new TestCase("Matrix stack", function(iterations) {
            var matrix1 = matrix_build_identity();
            var matrix2 = matrix_build_lookat(0, 0, 0, 1, 1, 1, 0, 1, 0);
            var matrix3 = matrix_build_projection_ortho(256, 256, -256, 256);
            var matrix4 = matrix_build_projection_perspective(256, 256, -256, 256);
            var matrix5 = matrix_build_projection_perspective_fov(45, 1, -256, 256);
            repeat (iterations) {
                matrix_stack_clear();
                matrix_stack_push(matrix1);
                matrix_stack_push(matrix2);
                matrix_stack_push(matrix3);
                matrix_stack_push(matrix4);
                matrix_stack_push(matrix5);
                matrix1 = matrix_stack_top();
            }
        }),
    ]),
    
    #endregion
    
    #region array vs bitsets
    new Benchmark("Array vs BitSets", [
        new TestCase("array add", function(iterations) {
            var array = array_create(ENTRIES_NUMBER, false);
            repeat (iterations) {
                var index = irandom(ENTRIES_NUMBER - 1);
                array[index] = true;
            }
        }),
        new TestCase("array has", function(iterations) {
            var array = array_create(ENTRIES_NUMBER, false);
            repeat (iterations) {
                var index = irandom(ENTRIES_NUMBER - 1);
                var n = array[index];
            }
        }),
        // new TestCase("bitset8 add", function(iterations) {
        //     var bitstet8 = new BitSet8(ENTRIES_NUMBER);
        //     repeat (iterations) {
        //         var index = irandom(ENTRIES_NUMBER - 1);
        //         bitstet8.add(index);
        //     }
        // }),
        // new TestCase("bitset8 has", function(iterations) {
        //     var bitstet8 = new BitSet8(ENTRIES_NUMBER);
        //     repeat (iterations) {
        //         var index = irandom(ENTRIES_NUMBER - 1);
        //         var n = bitstet8.has(index);
        //     }
        // }),
        // new TestCase("bitset16 add", function(iterations) {
        //     var bitstet16 = new BitSet16(ENTRIES_NUMBER);
        //     repeat (iterations) {
        //         var index = irandom(ENTRIES_NUMBER - 1);
        //         bitstet16.add(index);
        //     }
        // }),
        // new TestCase("bitset16 has", function(iterations) {
        //     var bitstet16 = new BitSet16(ENTRIES_NUMBER);
        //     repeat (iterations) {
        //         var index = irandom(ENTRIES_NUMBER - 1);
        //         var n = bitstet16.has(index);
        //     }
        // }),
        // new TestCase("bitset32 add", function(iterations) {
        //     var bitset32 = new BitSet32(ENTRIES_NUMBER);
        //     repeat (iterations) {
        //         var index = irandom(ENTRIES_NUMBER - 1);
        //         bitset32.add(index);
        //     }
        // }),
        // new TestCase("bitset32 has", function(iterations) {
        //     var bitset32 = new BitSet32(ENTRIES_NUMBER);
        //     repeat (iterations) {
        //         var index = irandom(ENTRIES_NUMBER - 1);
        //         var n = bitset32.has(index);
        //     }
        // }),
        new TestCase("bitsetarray add", function(iterations) {
            var bitsetarray = new BitSetArray(ENTRIES_NUMBER);
            repeat (iterations) {
                var index = irandom(ENTRIES_NUMBER - 1);
                bitsetarray.add(index);
            }
        }),
        new TestCase("bitsetarray has", function(iterations) {
            var bitsetarray = new BitSetArray(ENTRIES_NUMBER);
            repeat (iterations) {
                var index = irandom(ENTRIES_NUMBER - 1);
                var n = bitsetarray.has(index);
            }
        }),
        new TestCase("bitset64 add", function(iterations) {
            var bitset64 = new BitSet64(ENTRIES_NUMBER);
            repeat (iterations) {
                var index = irandom(ENTRIES_NUMBER - 1);
                bitset64.add(index);
            }
        }),
        new TestCase("bitset64 has", function(iterations) {
            var bitset64 = new BitSet64(ENTRIES_NUMBER);
            repeat (iterations) {
                var index = irandom(ENTRIES_NUMBER - 1);
                var n = bitset64.has(index);
            }
        }),
        // new TestCase("bitsetbuffer8 add", function(iterations) {
        //     var bitsetbuffer8 = new BitSetBuffer8(ENTRIES_NUMBER);
        //     repeat (iterations) {
        //         var index = irandom(ENTRIES_NUMBER - 1);
        //         bitsetbuffer8.add(index);
        //     }
        // }),
        // new TestCase("bitsetbuffer8 has", function(iterations) {
        //     var bitsetbuffer8 = new BitSetBuffer8(ENTRIES_NUMBER);
        //     repeat (iterations) {
        //         var index = irandom(ENTRIES_NUMBER - 1);
        //         var n = bitsetbuffer8.has(index);
        //     }
        // }),
        // new TestCase("bitsetbuffer16 add", function(iterations) {
        //     var bitsetbuffer16 = new BitSetBuffer16(ENTRIES_NUMBER);
        //     repeat (iterations) {
        //         var index = irandom(ENTRIES_NUMBER - 1);
        //         bitsetbuffer16.add(index);
        //     }
        // }),
        // new TestCase("bitsetbuffer16 has", function(iterations) {
        //     var bitsetbuffer16 = new BitSetBuffer16(ENTRIES_NUMBER);
        //     repeat (iterations) {
        //         var index = irandom(ENTRIES_NUMBER - 1);
        //         var n = bitsetbuffer16.has(index);
        //     }
        // }),
        // new TestCase("bitsetbuffer32 add", function(iterations) {
        //     var bitsetbuffer32 = new BitSetBuffer32(ENTRIES_NUMBER);
        //     repeat (iterations) {
        //         var index = irandom(ENTRIES_NUMBER - 1);
        //         bitsetbuffer32.add(index);
        //     }
        // }),
        // new TestCase("bitsetbuffer32 has", function(iterations) {
        //     var bitsetbuffer32 = new BitSetBuffer32(ENTRIES_NUMBER);
        //     repeat (iterations) {
        //         var index = irandom(ENTRIES_NUMBER - 1);
        //         var n = bitsetbuffer32.has(index);
        //     }
        // }),
        new TestCase("bitsetbuffer64 add", function(iterations) {
            var bitsetbuffer64 = new BitSetBuffer64(ENTRIES_NUMBER);
            repeat (iterations) {
                var index = irandom(ENTRIES_NUMBER - 1);
                bitsetbuffer64.add(index);
            }
        }),
        new TestCase("bitsetbuffer64 has", function(iterations) {
            var bitsetbuffer64 = new BitSetBuffer64(ENTRIES_NUMBER);
            repeat (iterations) {
                var index = irandom(ENTRIES_NUMBER - 1);
                var n = bitsetbuffer64.has(index);
            }
        }),
    ]),
    #endregion
    
    #region polymorphic functions
    new Benchmark("Conditions vs polymorphic functions", [
        new TestCase("conditions plain", function(iterations) {
            repeat (iterations) {
                var config = irandom(7);
                switch (config) {
                    case 0: var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); break;
                    case 1: var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); break;
                    case 2: var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); break;
                    case 3: var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); break;
                    case 4: var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); break;
                    case 5: var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); break;
                    case 6: var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); break;
                    case 7: var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); break;
                }
            }
        }),
        new TestCase("conditions call", function(iterations) {
            func0 = function() { var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); };
            func1 = function() { var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); };
            func2 = function() { var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); };
            func3 = function() { var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); };
            func4 = function() { var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); };
            func5 = function() { var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); };
            func6 = function() { var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); };
            func7 = function() { var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); };
            
            repeat (iterations) {
                var config = irandom(7);
                switch (config) {
                    case 0: var result = func0(); break;
                    case 1: var result = func1(); break;
                    case 2: var result = func2(); break;
                    case 3: var result = func3(); break;
                    case 4: var result = func4(); break;
                    case 5: var result = func5(); break;
                    case 6: var result = func6(); break;
                    case 7: var result = func7(); break;
                }
            }
        }),
        new TestCase("polymorphic", function(iterations) {
            funcs = array_create(8);
            
            funcs[0] = function() { var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); };
            funcs[1] = function() { var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); };
            funcs[2] = function() { var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); };
            funcs[3] = function() { var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); };
            funcs[4] = function() { var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); };
            funcs[5] = function() { var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); };
            funcs[6] = function() { var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); };
            funcs[7] = function() { var result = dot_product_3d(1234, 2345, 3456, 4567, 5678, 6789); };
            
            repeat (iterations) {
                var config = irandom(7);
                funcs[config]();
            }
        })
    ]),
    #endregion
    
    #region lerp
    new Benchmark("Lerp", [
        new TestCase("runtime", function(iterations) {
            repeat (iterations) {
                var a = random(1000);
                var b = random(1000);
                var t = random(1);
                var result = lerp(a, b, t);
            }
        }), new TestCase("manually", function(iterations) {
            repeat (iterations) {
                var a = random(1000);
                var b = random(1000);
                var t = random(1);
                var result = a + (b - a) * t;
            }
        }), new TestCase("dt runtime", function(iterations) {
            repeat (iterations) {
                var a = random(1000);
                var b = random(1000);
                var t = random(1);
                var result = lerp(a, b, 1 - power(1 - t, t));
            }
        }), new TestCase("dt manually", function(iterations) {
            repeat (iterations) {
                var a = random(1000);
                var b = random(1000);
                var t = random(1);
                var result = (a - b) * power(1 - t, t) + b;
            }
        }), new TestCase("dt exp", function(iterations) {
            repeat (iterations) {
                var a = random(1000);
                var b = random(1000);
                var t = random(1);
                var result = (a - b) * exp(t * ln(1 - t)) + b;
            }
        }), new TestCase("decay manually", function(iterations) {
            repeat (iterations) {
                var a = random(1000);
                var b = random(1000);
                var t = random(1);
                var result = (a - b) * exp(0.288 * t) + b;
            }
        }),
    ]),
    #endregion
    
    #region distances
    new Benchmark("Distances", [
        new TestCase("point_distance_3d", function(iterations) {
            var x1 = 0;
            var y1 = 10;
            var z1 = -45;
            var x2 = 150;
            var y2 = 200;
            var z2 = -500;
            var dist = 100;
            repeat (iterations) {
                var result = point_distance_3d(x1, y1, z1, x2, y2, z2) < dist;
            }
        }),
        new TestCase("dot_product_3d (sqared)", function(iterations) {
            var x1 = 0;
            var y1 = 10;
            var z1 = -45;
            var x2 = 150;
            var y2 = 200;
            var z2 = -500;
            
            var distX = x1-x2;
            var distY = y1-y2;
            var distZ = z1-z2;
            
            var dist2 = sqr(100);
            repeat (iterations) {
                var result = dot_product_3d(distX, distY, distZ, distX, distY, distZ) < dist2;
            }
        }),
        new TestCase("distance (sqared)", function(iterations) {
            var x1 = 0;
            var y1 = 10;
            var z1 = -45;
            var x2 = 150;
            var y2 = 200;
            var z2 = -500;
            
            var distX = x1-x2;
            var distY = y1-y2;
            var distZ = z1-z2;
            
            var dist2 = sqr(100);
            repeat (iterations) {
                var result = sqr(distX) + sqr(distY) + sqr(distZ) < dist2;
            }
        })
    ]),
    #endregion
    
    #region buffer padding
    
    new Benchmark("Buffer Padding", [
        new TestCase("Non-padded", function(iterations) {
            var i = 0;
            var address = 0;
            
            repeat (iterations) {
                if (i % 2 == 0) {
                    buffer_peek(bufferTest, address, buffer_u32);
                    address += ByteSize.buffer_u32;
                } else {
                    buffer_peek(bufferTest, address, buffer_u64);
                    address += ByteSize.buffer_u64;
                }
            }
            
            i++;
        }, bufferInitNonPadded),
        new TestCase("Padded", function(iterations) {
            var i = 0;
            var address = 0;
            
            repeat (iterations) {
                if (i % 2 == 0) {
                    buffer_peek(bufferTest, address, buffer_u32);
                    address += ByteSize.buffer_u64;
                } else {
                    buffer_peek(bufferTest, address, buffer_u64);
                    address += ByteSize.buffer_u64;
                }
            }
            
            i++;
        }, bufferInitPadded),
    ]),
    
    #endregion
];

#region definitions
function Vector2(x, y) constructor {
    self.x = x;
    self.y = y;
    static Add = function(vec) {
        return new Vector2(self.x + vec.x, self.y + vec.y);
    };
    static Dot = function(vec) {
        return dot_product(vec.x, vec.y, self.x, self.y);
    };
}

function Vector3(x, y, z) constructor {
    self.x = x;
    self.y = y;
    self.z = z;
    static Add = function(vec) {
        return new Vector3(self.x + vec.x, self.y + vec.y, self.z + vec.z);
    };
    static Dot = function(vec) {
        return dot_product_3d(vec.x, vec.y, vec.z, self.x, self.y, self.z);
    };
}

function svec2(x, y) {
    static buffer = buffer_create(8, buffer_fixed, 4);
    buffer_poke(buffer, 0, buffer_f32, x);
    buffer_poke(buffer, 4, buffer_f32, y);
    return buffer_peek(buffer, 0, buffer_u64);
}
function svec2_add(v1, v2) {
    static buffer = buffer_create(16, buffer_fixed, 4);
    static buffer_out = buffer_create(8, buffer_fixed, 4);
    buffer_poke(buffer, 0, buffer_u64, v1);
    buffer_poke(buffer, 8, buffer_u64, v2);
    buffer_poke(buffer_out, 0, buffer_f32, buffer_peek(buffer, 0, buffer_f32) + buffer_peek(buffer, 8, buffer_f32));
    buffer_poke(buffer_out, 4, buffer_f32, buffer_peek(buffer, 4, buffer_f32) + buffer_peek(buffer, 12, buffer_f32));
    return buffer_peek(buffer_out, 0, buffer_u64);
}
function svec2_dot(v1, v2) {
    static buffer = buffer_create(16, buffer_fixed, 4);
    buffer_poke(buffer, 0, buffer_u64, v1);
    buffer_poke(buffer, 8, buffer_u64, v2);
    return dot_product(
        buffer_peek(buffer, 0, buffer_f32),
        buffer_peek(buffer, 4, buffer_f32),
        buffer_peek(buffer, 8, buffer_f32),
        buffer_peek(buffer, 12, buffer_f32)
    );
}

function svec2_x(vec) {
    static buffer = buffer_create(8, buffer_fixed, 4);
    buffer_poke(buffer, 0, buffer_u64, vec);
    return buffer_peek(buffer, 0, buffer_f32);
}

function svec2_y(vec) {
    static buffer = buffer_create(8, buffer_fixed, 4);
    buffer_poke(buffer, 0, buffer_u64, vec);
    return buffer_peek(buffer, 4, buffer_f32);
}

function avec2(x, y) {
    return [x, y];
}

function avec2_add(v1, v2) {
    return [v1[0] + v2[0], v1[1] + v2[1]];
}

function avec2_dot(v1, v2) {
    return v1[0] * v2[0] + v1[1] * v2[1];
}

function avec3(x, y, z) {
    return [x, y, z];
}

function avec3_add(v1, v2) {
    return [v1[0] + v2[0], v1[1] + v2[1], v1[2] + v2[2]];
}

function avec3_dot(v1, v2) {
    return v1[0] * v2[0] + v1[1] * v2[1] + v1[2] * v2[2];
}
#endregion

// deal with command line stuff after all of the benchmarks have been defined

var ide_cmd_args = [
    //"Fast inverse square root", "-trials", 5,
    //"-dontkill", "-file", "C:/Users/drago/results.txt",
    //"Math Functions", "Fast Loops"
];

if (GM_build_type == "run") {
    deal_with_cmd_args(ide_cmd_args);
} else {
    var n = parameter_count() - 1
    var cmd_args = array_create(n);
    for (var i = 0; i < n; i++) {
        cmd_args[i] = parameter_string(i + 1);
    }
    deal_with_cmd_args(cmd_args);
}

Benchmarks = array_concat(BenchmarksCustom, Benchmarks);