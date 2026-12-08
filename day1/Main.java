package day1;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

public class Main {
    public static List<String> processEmails(List<String> list) {
        List<String> result = new ArrayList<>();
        for (String item : list) {
            if (item != null && item.contains("@")) {
                int lastAtIndex = item.lastIndexOf('@');
                String prefix = item.substring(0, lastAtIndex).replace("@", "");
                result.add(prefix + "@...");
            }
        }
        return result;
    }

    public static void main(String[] args) {
        ArrayList<String> list = new ArrayList<>(Arrays.asList(
                "Java", "JavaCore", "List", "ArrayList",
                "tran.the.dung@vsi-international.com",
                "dungtt@gmail.com",
                "d@ung@vsi-international.com",
                "VietSoftw@re@vsi-international.com",
                "@@@gmail.com"));

        List<String> result = processEmails(list);
        System.out.println(result);
    }
}
