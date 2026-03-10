#include <iostream>
using namespace std;

int main() {
    int n;
    cin >> n;

    if (n == 0) {
        cout << "No set bit in 0" << endl;
        return 0;
    }

    int ans = 1;

    while (ans * 2 <= n) {
        ans = ans * 2;
    }

    cout << "MSB value = " << ans << endl;

    return 0;
}