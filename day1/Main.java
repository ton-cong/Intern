package day1;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

public class Main {

    private static final String AT_SYMBOL = "@";
    private static final int ZERO = 0;

    public static List<String> processEmails(List<String> list) {

        List<String> result = new ArrayList<>();

        if (list == null || list.isEmpty()) {
            return result;
        }

        for (String item : list) {

            if (item == null || !item.contains(AT_SYMBOL)) {
                continue;
            }

            int lastAtIndex = item.lastIndexOf(AT_SYMBOL);

            String prefix = item.substring(ZERO, lastAtIndex)
                                .replace(AT_SYMBOL, "");

            if (prefix.isEmpty()) {
                continue;
            }

            result.add(prefix + "@...");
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
                "@@@gmail.com"
        ));

        List<String> result = processEmails(list);

        System.out.println(result);
    }
}
