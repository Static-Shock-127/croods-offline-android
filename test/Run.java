import com.croodsoffline.LocalServer;
public class Run {
    public static void main(String[] a) throws Exception {
        LocalServer.start(a[0], a[1]);
        Thread.sleep(Long.MAX_VALUE);
    }
}
