DROP POLICY IF EXISTS "المقالات المنشورة مرئية للجميع" ON public.articles;
DROP POLICY IF EXISTS "المقالات المنشورة للزوار" ON public.articles;
DROP POLICY IF EXISTS "الإدارة ترى كل المقالات" ON public.articles;
CREATE POLICY "المقالات المنشورة للزوار"
ON public.articles
FOR SELECT
TO anon, authenticated
USING (status = 'published');
CREATE POLICY "الإدارة ترى كل المقالات"
ON public.articles
FOR SELECT
TO authenticated
USING (public.has_role(auth.uid(), 'admin'::app_role));

DROP POLICY IF EXISTS "دروس منشورة للجميع" ON public.lessons;
DROP POLICY IF EXISTS "الدروس المنشورة للزوار" ON public.lessons;
DROP POLICY IF EXISTS "الإدارة ترى كل الدروس" ON public.lessons;
CREATE POLICY "الدروس المنشورة للزوار"
ON public.lessons
FOR SELECT
TO anon, authenticated
USING (status = 'published');
CREATE POLICY "الإدارة ترى كل الدروس"
ON public.lessons
FOR SELECT
TO authenticated
USING (public.has_role(auth.uid(), 'admin'::app_role));