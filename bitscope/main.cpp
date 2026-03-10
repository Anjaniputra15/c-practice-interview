// ========== INCLUDES ==========
#include <iostream>       // cout, cin — screen pe print karne ke liye
#include <bit>            // countl_zero, countr_zero, has_single_bit — C++20 bit functions
#include <cstdint>        // uint32_t, int64_t jaise fixed-size integer types
#include <cassert>        // assert() — debugging ke liye, condition fail toh program rokdo
#include<type_traits>     // make_unsigned_t — type ko unsigned mein convert karne ka tool
#include<concepts>        // std::unsigned_integral, std::integral — template constraints

// ========== DAY 1: inspect_value ==========

// ye function kisi bhi unsigned integer ki bits dikhata hai
// template hai — matlab uint8_t, uint32_t, uint64_t sab pe chalega
// std::unsigned_integral constraint = sirf unsigned types allowed hain
template<std::unsigned_integral T>
void inspect_value(T value){
    // T ko unsigned mein convert karo (yahan already unsigned hai, lekin safe practice)
    using U = std::make_unsigned_t<T>;
    // static_cast se explicitly type badlo — implicit conversion se compiler warn karega
    U u_value = static_cast <U>(value);
    // original value print karo
    std::cout << "Value: " << value << "\n";
    // unsigned version print karo (negative tha toh bada positive number dikhega)
    std::cout << "Unsigned: " << u_value << "\n";
    // bitset<N> = N bits ka binary string banata hai
    // sizeof(T)*8 = type kitne bytes ka hai × 8 = total bits (e.g. int = 4 bytes = 32 bits)
    std::cout << "Binary: " << std::bitset<sizeof(T)*8>(u_value) << "\n";
}

int main(){
    // sync_with_stdio(false) = C++ streams ko C stdio se decouple karo — faster I/O
    std::ios_base::sync_with_stdio(false);
    // cin.tie(NULL) = cin ko cout se untie karo — aur bhi fast I/O (competitive coding trick)
    std::cin.tie(NULL);
    // 42 ki bits dekho — simple positive number
    inspect_value(42u);
    // -42 pass karna hai toh unsigned_integral constraint ki wajah se nahi chalega
    // agar -42 bhi dekhna hai toh inspect_value ka constraint std::integral karo
    inspect_value(42u);
    return 0;
}
