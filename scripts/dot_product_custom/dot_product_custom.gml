function dot_product_custom(x1, y1, x2, y2) {
    gml_pragma("forceinline");
    return  x1 * x2 + y1 * y2;
}