import java.util.HashSet;

public class Qn141 {
    public static boolean hasCycle(ListNode head) {
        HashSet<ListNode> set = new HashSet<>();

        for (ListNode t = head; t != null; t = t.next) {
            if (set.contains(t)) return true;
            set.add(t);
        }
        return false;
    }
    // floyd's circle detection algorithm (Hare & Tortoise algo)
    public static boolean hasCycle2(ListNode head) {
        if (head == null) return false;
        ListNode fast = head, slow = head;
        while (fast != null && fast.next != null) {
            fast = fast.next.next;
            slow = slow.next;
            if (fast == slow) return true;
        }
        return false;
    }
    public static void main(String[] args) {
        
    }
}
