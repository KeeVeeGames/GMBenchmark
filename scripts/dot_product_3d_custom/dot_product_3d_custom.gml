function dot_product_3d_custom(x1, y1, z1, x2, y2, z2) {
    gml_pragma("forceinline");
    return  x1 * x2 + y1 * y2 + z1 * z2;
}