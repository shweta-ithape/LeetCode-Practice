class Solution {
    public String clearDigits(String s) {
        char[] res = new char[s.length()];
        int top = 0;

        for (int i = 0; i < s.length(); i++) {
            char ch = s.charAt(i);

            if (Character.isDigit(ch)) {
                if (top > 0) {
                    top--;
                }
            } else {
                res[top++] = ch;
            }
        }

        return new String(res, 0, top);
    }
}