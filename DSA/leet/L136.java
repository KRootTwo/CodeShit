public class L136 {
	public static int singleNumber(int[] nums) {
		int n = 0;
		for (int i : nums) {
			n ^= i;
		}
		return n;
	}
	public static void main(String[] args) {
		
	}

}
