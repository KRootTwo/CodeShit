public class L172 {
	public static int trailingZeroes(int n) {
	    int s = 0;

	    for (int i = 1; Math.pow(5, i) <= n; i++) {
	        s += (int) (n / Math.pow(5, i));
	    }

	    return s;
	}
	public static void main(String[] args) {
		System.out.println(trailingZeroes(10));
	}
}
