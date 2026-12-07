public class L268 {
	public static int missingNumber(int[] nums) {
		int len = nums.length;
		int xor = 0;
		
		for (int i = 0; i < len; i++) {
			xor ^= i;
			xor ^= nums[i];
		}
		return xor ^= len;
	}
	public static void main(String[] args) {
		
	}
}
