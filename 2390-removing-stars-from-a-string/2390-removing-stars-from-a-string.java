class Solution {
    public String removeStars(String s) {
        Stack<Character> s1 = new Stack<>();

        for(int i = 0 ; i < s.length(); i++){
            char ch = s.charAt(i);

            if(ch != '*'){
                s1.push(ch);
            }
            if(ch == '*'){
                s1.pop();
            }
        }
        StringBuilder sb = new StringBuilder();

        for(char ch : s1){
            sb.append(ch);
        }
        return sb.toString();
    }
}