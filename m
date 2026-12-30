Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8518606A683
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 12:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nw+FjR/M
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xit4V-0000Sf-JA; Wed, 30 Dec 2026 07:46:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <makovick@gmail.com>)
 id 1xit4P-0000Pb-UK
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 07:46:22 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <makovick@gmail.com>)
 id 1xit4O-0005Mv-9O
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 07:46:21 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bdb10988eeso55706455e9.1
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 04:46:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798634778; x=1799239578; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=nafmoTyUY0DBBpiG81N7wiLvEwCjQCIidv/zRL7H2VI=;
 b=nw+FjR/Mc5QC7I43rMJ/lvoUvtD8lOfBBbX4zYcdLoiksHS8CpFJGGFWS3+65cEWW2
 Mbkynsc7rNRPBBeFMn4hhYd8Z8WiT/H2KskWMfxh9FU7MjxhjyPI0+Ev8aZuUo8XjQp7
 kARGvlu9G4E29KBcVMfS1AeAPjVXVSQ+IVkAc5lRP/m3i81Yi87+bi3wTzBP3DRm5ub4
 iFE3qmiSh0DC7UdtAIM8ACFpLMde6cekRTpCzpaHs7+UpT9ke3FDDaaEGv3kE19xiZzz
 Uh7T/86O6L2q2jqmcdFFoQG1R0qI05A1F81GBTlnbcMClMQmcMgzaUA+Bvp/CH5DNLEJ
 cDrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634778; x=1799239578;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=nafmoTyUY0DBBpiG81N7wiLvEwCjQCIidv/zRL7H2VI=;
 b=ZEYTnYwkel8dleDDcwB8JhX5aAZXAiinL0zAo+rTU+xuBA/qqcWApJQvYAL2t0FmuR
 Sb0Mfpz9DUo/QzFTddY27qpXq56PVIF3b2VmvT2kQjQ7MuCYrx4+EVMroM0DTMnalNDr
 L5eNUOEw2FOe0BjkRiOrBs6O16R3JaY9oxkUnpb/pc74MoZUdB1Jie9CV7yGUyjvfNVs
 hbxaeMWnSyUovfCWrTaIZsFq8GS6f6Akxei3ACFxL/wCLHEUKy/azkKITyjt/Lwm+Z7u
 mF0RYcYJ26ZWXgz5oKYhfZ2NldSesHlA+gJY+mKacH+CsMFJbW1Aofxxw53OSP4CFC2E
 Y9kg==
X-Gm-Message-State: AB4q+uF2pbpvEiFKctNIW2oRvJek3IN4Ppm5fo/UORQK25WXRUOY9nLH
 yNKzpBu+Zrt0+breAZswsuI844kyFXDEcz3k0JcomFsoHxypUcWNH+MMsaIngA==
X-Gm-Gg: AZFdTZdH6REdZjrtBCmpsfvFuYwxGZUiXW+PQlZxr3HxWih2JjMFl8JZGhEk9PU1T27
 rXYleJmQjrmG3P/tB9FeZ+EqvAxbX4Bk3ix4yM8F9Ti/08Nf7DcDls0tc+pDsOFmpXJiVUqMwYr
 4iYtxtZhTkfNsRTlDb6LAXLHvd4E5lEUom11FXDwprMfr9+EvLvgz3hCQ1l3g1Li7Fdl2CFrsWQ
 NaTdIGm5sGc9ad4r2gMejCKmmuPAZz7JCMN0X2EC1lE+siA++DPdAun4ldoU/myIgP9M9TNMXt6
 PT5VSow6ShtH5lPsKmWVK29WR2z+pP0Wdc91/E31j74fXavKaeLzhtRek+870UD4Vd+73Yry+Fg
 OvlGtGpb0tOYM1BP7/iWcznwO58dW+WSJ8mtLXuUh+6ry+4BAzK7b6WdkGQWxiyXbjS1Cy9Wkli
 FF3RIagSGE/z+cYzBJSpDhASpzaT2cAAw6ixaQZrvGBt8GQ0jX91DkdqHEJdiCF7hv4dtVVrxhl
 LoAou9Z6/xuglBgjAeef+w0zST6ZAg3+O+iUCNEdZYlDBFxEqqlspLwizSnsgTxu/ML5b9NMhHo
 D2WnHcbdpoE1gsFhuO/ZqgNrhrx74UVwqWHPs5uLLSA+RaGGtanmgec=
X-Received: by 2002:a05:600c:34d3:b0:4bd:c114:f2a6 with SMTP id
 5b1f17b1804b1-4bdcf8cc1a8mr409770475e9.16.1798634778074; 
 Wed, 30 Dec 2026 04:46:18 -0800 (PST)
Received: from [192.168.0.10] ([2a03:ab00:1000:1b60:331a:b316:78f6:effc])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb734a072sm789585365e9.8.2026.12.30.04.46.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:46:17 -0800 (PST)
From: Jindrich Makovicka <makovick@gmail.com>
Date: Wed, 30 Dec 2026 13:46:04 +0100
Subject: [PATCH] ui/gtk: wrap drawing area in GdkWindow if needed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-gtk-wrap-drawing-area-v1-1-e9d1d1ad715f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDsQo0j1KqWL0YzpKKQysVUQ7
 27U5Vv8v0FkFY7QZBso/yXKNyTkjwy6DwXPKC4ZrLFVbguDfh5xUZrQKS0SPJIyIRmu6FlSXzs
 LqZ2Ue1mv7+t9O/7agbv5nMG+H/qKjt55AAAA
X-Change-ID: 20261230-gtk-wrap-drawing-area-a0e6a84af9d2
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

When using -display gtk,gl=on , gd_update_cursor affects the whole
QEMU window including the title bar and menu, not just guest screen.

Ensure the drawing area always has its own GdkWindow to limit
gdk_window_set_cursor reach.

Signed-off-by: Jindrich Makovicka <makovick@gmail.com>
---
When using -display gtk,gl=on , gd_update_cursor affects the whole
QEMU window including the title bar and menu, not just guest screen.

Ensure the drawing area always has its own GdkWindow to limit
gdk_window_set_cursor reach.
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

---
base-commit: a8576ec53c3204c6335270e7b71270da272bf56a
change-id: 20261230-gtk-wrap-drawing-area-a0e6a84af9d2

Best regards,
--  
Jindrich Makovicka


