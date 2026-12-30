Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373CE606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 17:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gNRJ5qJG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xixhS-0002sI-VC; Wed, 30 Dec 2026 12:42:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <makovick@gmail.com>)
 id 1xixhG-0002qn-TU
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 12:42:51 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <makovick@gmail.com>)
 id 1xixhE-0006UL-44
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 12:42:46 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bdc09f8e68so65474655e9.1
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 09:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798652562; x=1799257362; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Tj965OcnFOtVw5WSOGcP1w7jRdT/dAMBu7zLdCcscXM=;
 b=gNRJ5qJGK6qGVfOjYyjdt8VsPlRPfOx1vbgtQE92yEX6x8MoT2HtFL5m7+TyTXW9TG
 mC7XdvFw/pZl0DG0p4d5lyvqJPkgtUeb6O+WTFlqsVNcBtlndnRatHbS52cDqE6E878Y
 FZBlUKMVWqIgIXSy3VUB+hvh5yrIcXx++JFyCommBqlhQR0RyJt1aUi/SAsfWOKBlbNF
 O2r+fP3jqFcCLSu/+1cdaOnoGhcWo/mHDbqh5XTP+dya0Fr6MHOET9Kgv5+TByzx5znr
 zyrjXvTSQKEWDQeTK1ZedJC03uJG5eyfRrbILMPHDJCyGqJMDqIoyvvbcytOquTUU3bT
 +JWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798652562; x=1799257362;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Tj965OcnFOtVw5WSOGcP1w7jRdT/dAMBu7zLdCcscXM=;
 b=ZUaGrVJgq14EWoW04x1MhSV/B8kuVdIuhlbRvD253kVmChYW9ma1Ux8mik0uXPUd5T
 UyJ2kUltBdJsQz1m04N8gs2AM49w5TZ2U5Sk/r/7L86fWZxL+lScsT2gCeE+Cbsvt/XU
 HJBFNnp2Zcdi3IODlOxYZSadL3lQTBSgA8VlLpDLAnUiQQXHAEE/VRXHj/F5I+MPzO8a
 m5L5ZqVcWhdfNPl/ywi8QEtRf7EqdgBaK01DWLbtW6Q/7p9ZQDcleoFUpgcVFM+qJ2pc
 KtAV2ks262/LjVmEHfrjwcDdoYGmng/UOi7F76EjBhHPjGpXtgoa9zCEp7ACdmKloFA8
 2jZA==
X-Gm-Message-State: AB4q+uFS67Jc3ZlsQrvJL6xcmev3obXZ/JS1cm70Fg/uL6RFG9Aw7y20
 hbgIuxaTP8s7zJyFQZ5YNv0pbDW3kRW5IVFBNl1sohDnpjc0db4f7n3y
X-Gm-Gg: AZFdTZesAXzOd3TuEzVSQDTctvnStk97TAa8Moiwh7SH4NY134u2wrwOqOkHyfmgn7J
 i/Yjj2Mmt3KmM+mS2yn9Vb//VaHfXWIaT/DgKsj+UYlAsc+vl/mB1y9YGs++qaaf/6sWbhxxS3f
 xmerqqZyA2YqoOfOYybPsqSxkLEu9hggMKkdhHWgV6WI9/KnA3T17Pfc2wlv5bzykVcl1xbdPha
 aS0CHtUBND0Jx1gbkonMShg/mIRERAB87XFPijEuK4gEAUK39811EacXcOJwQbmDIWjVS0Q0Jw7
 1HB7aaEba3LCr9zecgWcNynI/W5berb9h/f2bCP7Slyx7TY3vnlCZiiUbx2wY9ytooNb7hFsCxv
 Jyazg8IMZGFNi5gW+XwoshAc6GV1F4sSnWKU/2qw46FxLRsGUb0MJ6mY1P9U/ivRjAHSgB18Aaq
 bkFqF9ut1JvWxhQDoFr/OMVQVJeEdt00cshtlaOSaV9LxekQ35b4poqu+X8aEM7UX8yFlVhzGv9
 mOfdGZiAU61vOsV05CMmy5aIwShrKuha7Hs1QWEhIrGTKrEbTHA7kCt63JW6D8Qy3RCAAaq2Mrv
 LA8inYDSWGCIG1dbAHr6QEoVoERvNH2PUf01u7N9fsl6FhFhiQhU6Hj2
X-Received: by 2002:a05:600c:8b74:b0:4bc:549a:d53 with SMTP id
 5b1f17b1804b1-4bdcf8958e3mr396045335e9.5.1798652562052; 
 Wed, 30 Dec 2026 09:42:42 -0800 (PST)
Received: from [192.168.0.10] ([2a03:ab00:1000:1b60:331a:b316:78f6:effc])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46af74bsm584502055e9.2.2026.12.30.09.42.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 09:42:41 -0800 (PST)
From: Jindrich Makovicka <makovick@gmail.com>
Date: Wed, 30 Dec 2026 18:42:37 +0100
Subject: [PATCH v2 1/2] ui/gtk: Wrap drawing area in GdkWindow if needed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-gtk-wrap-drawing-area-v2-1-96ecc5defad4@gmail.com>
References: <20261230-gtk-wrap-drawing-area-v2-0-96ecc5defad4@gmail.com>
In-Reply-To: <20261230-gtk-wrap-drawing-area-v2-0-96ecc5defad4@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Jindrich Makovicka <makovick@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=makovick@gmail.com; helo=mail-wm1-x335.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When using -display gtk,gl=on, display uses GtkGLArea that has no
GdkWindow on its own, so gd_update_cursor affects the whole
QEMU window including the title bar and menu, not just guest screen.

Ensure the drawing area always has its own GdkWindow to limit
gdk_window_set_cursor reach.

AI-used-for: code
Signed-off-by: Jindrich Makovicka <makovick@gmail.com>
---
 ui/gtk.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/ui/gtk.c b/ui/gtk.c
index 8d312d6a4b..e51a1f46f2 100644
--- a/ui/gtk.c
+++ b/ui/gtk.c
@@ -2511,7 +2511,18 @@ add_gfx_console(GtkDisplayState *s, QemuConsole *con)
     gtk_widget_set_can_focus(vc->gfx.drawing_area, TRUE);
 
     vc->type = GD_VC_GFX;
-    vc->tab_item = vc->gfx.drawing_area;
+    if (!gtk_widget_get_has_window(vc->gfx.drawing_area)) {
+        /*
+         * Widgets without their own GdkWindow (such as GtkGLArea) share the
+         * parent window, so setting the cursor on them would affect the whole
+         * toplevel window. Wrap them in a GtkEventBox to give them a dedicated
+         * GdkWindow.
+         */
+        vc->tab_item = gtk_event_box_new();
+        gtk_container_add(GTK_CONTAINER(vc->tab_item), vc->gfx.drawing_area);
+    } else {
+        vc->tab_item = vc->gfx.drawing_area;
+    }
     vc->focus = vc->gfx.drawing_area;
     gtk_notebook_append_page(GTK_NOTEBOOK(s->notebook),
                              vc->tab_item, gtk_label_new(vc->label));

-- 
2.55.0


