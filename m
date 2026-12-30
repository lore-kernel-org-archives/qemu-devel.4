Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42368606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 17:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=otLEW23C
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xixhW-0002tB-SU; Wed, 30 Dec 2026 12:43:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <makovick@gmail.com>)
 id 1xixhH-0002qo-0h
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 12:42:53 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <makovick@gmail.com>)
 id 1xixhE-0006WT-4J
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 12:42:46 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so58163425e9.1
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 09:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798652562; x=1799257362; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jf0LluOkCB3w3+BnV6Nn2+oOScjl6IcK2gegzTx/BBc=;
 b=otLEW23C6SiyfDeEdig0vv56a+Pycp6ubOnBNO343hzzhsaKO1Xo8bATMT0nOTPZA3
 Bdg6wOZJZebRIgdqsxs0a101qaLIbnitawslfsBlfDB9251wB1llQSh9Y9myPzwpg6va
 4tD1+LoA5b7Dr7tmnizF7jostEI9dhChZ4Z3jjZu8/UE4hVOBUke3UGoviR0JydhGEdu
 BvQoQWcXFiDs/y595aPp0/pLsdiJ7Qtvz4zi3CAyCHJuZ250tN968sbvJJtB21aesloO
 gq3Pk9OFbntfJbDOz7pAvlnEvE4QJe/wVtbE8qKIf50t9/+VFXCXOUwnOvfi1x8lHL2n
 JEuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798652562; x=1799257362;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jf0LluOkCB3w3+BnV6Nn2+oOScjl6IcK2gegzTx/BBc=;
 b=OSWkAJGC2XCgldtTBFY5/4qID+i3SZ0kk6XLh22YadmPUqV/iFIyNGzz324aWiLTHW
 0rny3r+xTG1adTvTflkrBOtYCBnkcyRCxXNKL9NQhDW2VGaawXnrv88hI42OkK6QMWWv
 hmpquvesE4g03yWF8uHo4ocv80kwA04ng7T/Rx/5Ryfuc1aYMn2WALfyUsunb1N3tjfV
 KHXeQja3RTT6SZdhGsUWwN8V200Eco64Z3guR2b8HlGvMcNjxwDFyLR0gRlt+fOTrxzG
 Pw5RLjtNPjYSeKaakB99rtmwwMXaKz/NGr3MvjWKiXUbDc4ItZmG7p4IOZEpM5EEuiM0
 iYyA==
X-Gm-Message-State: AB4q+uH8GaN3vRxSURjA70mIoP52EjGX1Ce5Pg2IoMf6p4nPGcUloZgK
 tsMcLjfWRrHPgYc05m3FAVR8k4/nUqCis1IdOBkn43ZZg1qlpJbu7s/p
X-Gm-Gg: AZFdTZfFNoa7f2ohLzTuFe7aKhKIsiYSw8cStvB8Z7qySSR0UHJT7qoyROA5HdpeTht
 U/wCHHTJfY4u+PLl+fL02Hi+lFAkegGJIwE1sVR1qCtKs8daIIs3+IlK7esN4stYxsOqhjNzW/O
 UAla0ieXYi6LKQWdCm2Biy5umgMQ2iVAw7fTtmZOE4Cn3sIExMzvwTrlB7gMuzFb6R5fW3JQMiR
 JBoGtV4xs3i0Rf6FgFjUZaK6O8SbbpLiie6NXRDDLutZfK9an2u+BvDNRE0HHKfJwMr60KHS4hT
 Y77OvemNudiiZhUisnwYDwsoVaULyUhg2WmaiCSoXf01vE6VkaUkRM7bEjV0SnYSFe16vAHUUjG
 y4xKSrNiJMXYwexEatS243lxxjFFCJ1dVSFmy6DmDyNW3SH9DrfUq01xwL7jN3+vVIs/3BU/3D1
 HcawbD3+P+YUcFbpwD+0HVvd8RxbgyqKfmTCRdrmJ4E7oySm6yX2ZkC+Itmr2Or7zxePY47eQfv
 i0rdNPAHfscE0oolsaLVTm/hMym6DierSnWbFsoYYyIOq0ql7dpOCZCKq5jpARLMydzcBr+SSkL
 UIlouuKHw/ROr++ys05HLmp+P8b4e59Y/mkGVvDnkIzzGnU9nvHB4oA=
X-Received: by 2002:a05:600c:34c6:b0:4bb:e992:1ddc with SMTP id
 5b1f17b1804b1-4bdcf8e36d6mr394740895e9.31.1798652562456; 
 Wed, 30 Dec 2026 09:42:42 -0800 (PST)
Received: from [192.168.0.10] ([2a03:ab00:1000:1b60:331a:b316:78f6:effc])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46af74bsm584502055e9.2.2026.12.30.09.42.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 09:42:42 -0800 (PST)
From: Jindrich Makovicka <makovick@gmail.com>
Date: Wed, 30 Dec 2026 18:42:38 +0100
Subject: [PATCH v2 2/2] ui/gtk: Avoid clobbering guest mouse cursor in
 gd_update_cursor
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-gtk-wrap-drawing-area-v2-2-96ecc5defad4@gmail.com>
References: <20261230-gtk-wrap-drawing-area-v2-0-96ecc5defad4@gmail.com>
In-Reply-To: <20261230-gtk-wrap-drawing-area-v2-0-96ecc5defad4@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Jindrich Makovicka <makovick@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=makovick@gmail.com; helo=mail-wm1-x330.google.com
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

In gd_update_cursor, preserve the cursor when already defined
instead of overwriting it unconditionally with null_cursor.

Fixes disappearing cursor with -device usb-tablet and virtio-gpu,
when gd_mouse_mode_change calls gd_update_cursor.

AI-used-for: code
Signed-off-by: Jindrich Makovicka <makovick@gmail.com>
---
 ui/gtk.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/ui/gtk.c b/ui/gtk.c
index e51a1f46f2..2fa8d1aafc 100644
--- a/ui/gtk.c
+++ b/ui/gtk.c
@@ -143,6 +143,7 @@ static void gd_ungrab_pointer(GtkDisplayState *s);
 static void gd_grab_keyboard(VirtualConsole *vc, const char *reason);
 static void gd_ungrab_keyboard(GtkDisplayState *s);
 static void gd_rebuild_vc_menu(GtkDisplayState *s);
+static void gd_cursor_define(DisplayChangeListener *dcl, QEMUCursor *c);
 
 /** Utility Functions **/
 
@@ -218,7 +219,12 @@ static void gd_update_cursor(VirtualConsole *vc)
 
     window = gtk_widget_get_window(GTK_WIDGET(vc->gfx.drawing_area));
     if (s->full_screen || qemu_input_is_absolute(vc->gfx.dcl.con) || s->ptr_owner == vc) {
-        gdk_window_set_cursor(window, s->null_cursor);
+        QEMUCursor *c = qemu_console_get_cursor(vc->gfx.dcl.con);
+        if (c) {
+            gd_cursor_define(&vc->gfx.dcl, c);
+        } else {
+            gdk_window_set_cursor(window, s->null_cursor);
+        }
     } else {
         gdk_window_set_cursor(window, NULL);
     }

-- 
2.55.0


