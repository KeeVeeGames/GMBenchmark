function BitSetArray(length/*:int*/) constructor {
    array = array_create(length, false);
    
    static add = function(idx/*:number*/)/*->BitSetArray*/ {
        array[idx] = true;
        
        return self;
    }
    
    static has = function(idx/*:number*/)/*->bool*/ {
        return array[idx];
    }
}