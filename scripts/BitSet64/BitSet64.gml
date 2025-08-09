/**
 * A set of numbers, stored as bits in a typed array. The amount of numbers / 
 * the maximum number that can be stored is limited by the length, which is
 * fixed at construction time.
 */

function BitSet64(length/*:int*/) constructor {
    array = array_create(ceil(length / 64), int64(0));      /// @is {int[]}
    
    /// @description            Add a number to the set
    /// @param {number} idx     The number to add. Must be 0 <= idx < len
    /// @returns {BitSet64}       This
    static add = function(idx/*:number*/)/*->BitSet64*/ {
        var byte = (idx / 64) | 0;
        var bit = idx % 64;
        
        array[byte] |= 1 << bit;
        
        return self;
    }
    
    /// @description            Delete a number from the set
    /// @param {number} idx     The number to add. Must be 0 <= idx < len
    /// @returns {BitSet64}     This
    static remove = function(idx/*:number*/)/*->BitSet64*/ {
        var byte = (idx / 64) | 0;
        var bit = idx % 64;
        
        array[byte] &= ~(1 << bit);
        
        return self;
    }
    
    /// @description                Add or delete a number in the set, depending on the second argument
    /// @param {number} idx         The number to add or delete. Must be 0 <= idx < len
    /// @param {bool} value         If true, add the number, otherwise delete
    /// @return {bool}              Same as value
    static set = function(idx/*:number*/, value/*:bool*/)/*->bool*/ {
        var byte = (idx / 64) | 0;
        var bit = idx % 64;
        var m = 1 << bit;
            
        array[byte] ^= (-value ^ array[byte]) & m;      // -set == set * 255
        
        return value;
    }

    /// @description                Whether the number is in the set.
    /// @param {number} idx         The number to test. Must be 0 <= idx < len
    /// @return {bool}              If the number is in the set
    static has = function(idx/*:number*/)/*->bool*/ {
        var byte = (idx / 64) | 0;
        var bit = idx % 64;
        
        return !!(array[byte] & (1 << bit));
    }
    
    /// @description                                Iterate over the numbers that are in the set
    /// @param {function<number, void>} func        The function to call for each number.
    /// @return {BitSet64}                          This
    static forEach = function(func/*:function<number, void>*/)/*->BitSet64*/ {
        for (var byte = 0, length = array_length(array); byte < length; byte++) {
            var bit = 0;
            
            // bs[byte] may change during iteration
            while (array[byte] && bit < 64) {
                if (array[byte] & (1 << bit)) {
                    func(byte * 64 + bit);
                }
                
                bit++;
            }
        }
        
        return self;
    }
}