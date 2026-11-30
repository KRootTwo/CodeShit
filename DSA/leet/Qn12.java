import java.util.HashMap;

public class Qn12 {
    public static String intToRoman(int num) {
        HashMap<Integer, String> map = new HashMap<>();
        map.put(1,      "I");
        map.put(5,      "V");
        map.put(10,     "X");
        map.put(50,     "L");
        map.put(100,    "C");
        map.put(500,    "D");
        map.put(1000,   "M");

        StringBuilder res = new StringBuilder();
        int len = String.valueOf(num).length();

        while (len != 0) {
            int n = num % (10 * len);
            res.append(map.get(n));
        }
    }
}