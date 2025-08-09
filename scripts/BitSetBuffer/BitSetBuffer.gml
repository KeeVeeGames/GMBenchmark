function BitSetBuffer(_type/*:buffer_type*/, _width/*:int*/, length/*:int*/) constructor {
    type = _type;                                       /// @is {buffer_type}
    width = _width;                                     /// @is {int}
    array = array_create(ceil(length / width), 0);      /// @is {int[]}
    
    var size = length / 8;
    buffer = buffer_create(size, buffer_fixed, 1);
    buffer_fill(buffer, 0, _type, 0, size);
    
    /// @description            Add a number to the set
    /// @param {number} idx     The number to add. Must be 0 <= idx < len
    /// @returns {BitSetBuffer}       This
    static add = function(idx/*:number*/)/*->BitSetBuffer*/ {
        var byte = (idx / width) | 0;
        var bit = idx % width;
        
        buffer_poke(buffer, byte, type, buffer_peek(buffer, byte, type) | (1 << bit));
        
        return self;
    }
    
    /// @description            Delete a number from the set
    /// @param {number} idx     The number to add. Must be 0 <= idx < len
    /// @returns {BitSetBuffer}       This
    static remove = function(idx/*:number*/)/*->BitSetBuffer*/ {
        var byte = (idx / width) | 0;
        var bit = idx % width;
        
        buffer_poke(buffer, byte, type, buffer_peek(buffer, byte, type) & ~(1 << bit));
        
        return self;
    }
    
    /// @description                Add or delete a number in the set, depending on the second argument
    /// @param {number} idx         The number to add or delete. Must be 0 <= idx < len
    /// @param {bool} value         If true, add the number, otherwise delete
    /// @return {bool}              Same as value
    static set = function(idx/*:number*/, value/*:bool*/)/*->bool*/ {
        var byte = (idx / width) | 0;
        var bit = idx % width;
        var m = 1 << bit;
        
        buffer_poke(buffer, byte, type, buffer_peek(buffer, byte, type) ^ (-value ^ array[byte]) & m);  // -set == set * 255
        
        return value;
    }

    /// @description                Whether the number is in the set.
    /// @param {number} idx         The number to test. Must be 0 <= idx < len
    /// @return {bool}              If the number is in the set
    static has = function(idx/*:number*/)/*->bool*/ {
        var byte = (idx / width) | 0;
        var bit = idx % width;
        
        return !!(buffer_peek(buffer, byte, type) & (1 << bit));
    }
    
    /// @description                                Iterate over the numbers that are in the set
    /// @param {function<number, void>} func        The function to call for each number.
    /// @return {BitSetBuffer}                            This
    static forEach = function(func/*:function<number, void>*/)/*->BitSetBuffer*/ {
        // for (var byte = 0, length = array_length(array); byte < length; byte++) {
        //     var bit = 0;
            
        //     // bs[byte] may change during iteration
        //     while (array[byte] && bit < width) {
        //         if (array[byte] & (1 << bit)) {
        //             func(byte * width + bit);
        //         }
                
        //         bit++;
        //     }
        // }
        
        return self;
    }
}

function BitSetBuffer8(length/*:int*/) : BitSetBuffer(buffer_u8, 8, length) constructor {}

function BitSetBuffer16(length/*:int*/) : BitSetBuffer(buffer_u16, 16, length) constructor {}

function BitSetBuffer32(length/*:int*/) : BitSetBuffer(buffer_u32, 32, length) constructor {}

function BitSetBuffer64(length/*:int*/) : BitSetBuffer(buffer_u64, 64, length) constructor {}