/**
 * A set of numbers, stored as bits in a typed array. The amount of numbers / 
 * the maximum number that can be stored is limited by the length, which is
 * fixed at construction time.
 */

/// @abstract
function BitSet(_width/*:int*/, length/*:int*/) constructor {
    width = _width;                                     /// @is {int}
    array = array_create(ceil(length / width), 0);      /// @is {int[]}
    
    /// @description            Add a number to the set
    /// @param {number} idx     The number to add. Must be 0 <= idx < len
    /// @returns {BitSet}       This
    static add = function(idx/*:number*/)/*->BitSet*/ {
        var byte = (idx / width) | 0;
        var bit = idx % width;
        
        array[byte] |= 1 << bit;
        
        return self;
    }
    
    /// @description            Delete a number from the set
    /// @param {number} idx     The number to add. Must be 0 <= idx < len
    /// @returns {BitSet}       This
    static remove = function(idx/*:number*/)/*->BitSet*/ {
        var byte = (idx / width) | 0;
        var bit = idx % width;
        
        array[byte] &= ~(1 << bit);
        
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
            
        array[byte] ^= (-value ^ array[byte]) & m;      // -set == set * 255
        
        return value;
    }

    /// @description                Whether the number is in the set.
    /// @param {number} idx         The number to test. Must be 0 <= idx < len
    /// @return {bool}              If the number is in the set
    static has = function(idx/*:number*/)/*->bool*/ {
        var byte = (idx / width) | 0;
        var bit = idx % width;
        
        return !!(array[byte] & (1 << bit));
    }
    
    /// @description                                Iterate over the numbers that are in the set
    /// @param {function<number, void>} func        The function to call for each number.
    /// @return {BitSet}                            This
    static forEach = function(func/*:function<number, void>*/)/*->BitSet*/ {
        for (var byte = 0, length = array_length(array); byte < length; byte++) {
            var bit = 0;
            
            // bs[byte] may change during iteration
            while (array[byte] && bit < width) {
                if (array[byte] & (1 << bit)) {
                    func(byte * width + bit);
                }
                
                bit++;
            }
        }
        
        return self;
    }
}

/// @description            Create a 8-bit set
/// @param length           The length of the bit set, limiting the maximum value that can be stored in it to len - 1
function BitSet8(length/*:int*/) : BitSet(8, length) constructor {}

/// @description            Create a 16-bit set
/// @param length           The length of the bit set, limiting the maximum value that can be stored in it to len - 1
function BitSet16(length/*:int*/) : BitSet(16, length) constructor {}

/// @description            Create a 32-bit set
/// @param length           The length of the bit set, limiting the maximum value that can be stored in it to len - 1
function BitSet32(length/*:int*/) : BitSet(32, length) constructor {}