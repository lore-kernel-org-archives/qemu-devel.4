Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA98606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHgtbEHc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg718-0006mx-Do; Tue, 22 Dec 2026 16:03:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vatsalpatni73@gmail.com>)
 id 1xg3tg-0003Uq-E2
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:43:37 -0500
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <vatsalpatni73@gmail.com>)
 id 1xg3te-0003a7-9p
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:43:36 -0500
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-cd6028ff33fso624689a12.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 09:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797961412; x=1798566212; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uFTKX7cbbxraUZDjTtHjJASpzof/FPfo02hb5RJ5Bzg=;
 b=JHgtbEHcB5J84Rd7qFxBjZvL41eUR6Ebt9i7FLrVlj+fm5FFgIahtl3alldvAKq3zQ
 reAEXCtERlrfn7QzeaC1BMxw+uw76GhRzqM+Vk7BnoeWP4HDCXfryYFfssM4kndOCPyR
 rdOHbHwaPZe+WfUHfKC+pzylKNTLoysVeGOxB8TLDglzijIPVGyBVKnNjOo+oIteoKUE
 jTtWl5Al4h1aAA08hZnJg20Zrw9z1zxAoL5FqDhxR/bKWYD+Js9CilKzvPEt3LFtrb2r
 bg6gyAOpulMo0A/6uczAmpMzNS+DFeft88Mm6uUL8GwmLK9mcRnxnwxh2JoxpW1uI3qo
 imog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797961412; x=1798566212;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=uFTKX7cbbxraUZDjTtHjJASpzof/FPfo02hb5RJ5Bzg=;
 b=aRsIllhf2PvhR35er2eQ/3MMSY0/I+D/JMXHE3qezhLNdqpRUs+7/R/NkFKx+0LSDZ
 be5WmEZ4fmBMzyzU72Vd/zCI88Pve4igGNp2439Wmu7ThVBoJ3aklQfj6JPrWfp9jjyh
 1fixB0yioLo7vSSHhK+RJBhfz//Fuwo24DTv7aVSGlfmXmeNkMR24/vUJ31dcMv2eYEq
 h+rBteB3B+kE6wMo1sCx8F5CJXYj0r4jTS88wiKsV2OgyciPMQt6RLZALJgD+rDWHDlX
 sHPYnM8wM1Gfl8SgTZh72AnOpJ97OB777MMcPJxGbbbmjvGt7bUwRw+NmIPlQyHb0sLD
 JgCw==
X-Gm-Message-State: AB4q+uEXlHlw9YHWj4MdE8/UxS3LtHS21XreyUVG5Im2F+dck32pIzu3
 e9ifD0X+x5mdKpubSVJJeN9SlTD0v6CRJCKkNdTWvOTXVslaVzZAwk3tCNw4L0m+
X-Gm-Gg: AZFdTZfacdascppXWIhRt1TCl0K5NEuBcwaImD4dvoVUxfK0UGdMSkxiugJWuIriKSl
 nEeJ+OyhgXjsZm5UjBI/K2FHYiomKw4ZdGwUcMF+F9fF0PjivxNzKQ97k9BmYluDIQVB91dO/Wh
 A71KetnW2cZ6II//uaBH7keEhQZDEmIgeV0Y4Xl3BBcHPpbEbVmOY8fbNIozWxNTV5oXBpcZoq9
 rH6SFSk1G1a/6kB65MI8W4thQPSEdToj6Kg/coJzCqdEYGsR5nVGFtxnIlxkjqyIfbfygxP8f8j
 A+UC1u2MbM+c/agqyYcnTD7htQlprQmBvD01kKVKEG87X1oBs9+FXv2U7HvOpELM3L6JRoVkcIK
 UhYdmxG348AfzgHvUPKW1g0RszPNLCXeDp6sIO1SJC6QBAhEd4K/JRalz0LUIRfxt+qtCYnBdu+
 I3QR55iQ2hA5CCn/6sE+hiyaqj1agcFI4w46PIoyf0MEBHUNNXmNbMjKY2fECbgToxSitydL5gk
 WHexnwEUQnpZlY57CX5HVOvtriglfArt0SESPPr5sbLN3DFlqD49iL8ebwMAlYtNT/T2mdzk3bH
 najPclK8VprZmanQd9YTlQjC7mZSM19nBnwd+RFUwLMlJLdX9EmUafAU+IsYzAkZeMFETt7v7Aa
 bPLNHKmIKTLtKPFLwuXDusqzOG40YDbq6aI/1FfcvSTrQ
X-Received: by 2002:a05:6a20:10ca:b0:3fa:c1f3:5406 with SMTP id
 adf61e73a8af0-430dca37a96mr2761414637.12.1797961411782; 
 Tue, 22 Dec 2026 09:43:31 -0800 (PST)
Received: from Envy.localdomain ([152.59.126.66])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce43d5544casm3664869a12.2.2026.12.22.09.43.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:43:31 -0800 (PST)
From: Vatsalpatni73 <vatsalpatni73@gmail.com>
Date: Tue, 22 Dec 2026 17:43:19 +0000
Subject: [PATCH] ui: propagate Spice headers to UI consumers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-ui-spice-dependency-clean-v1-1-57116fc904f6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTuQBKLVq4iLNPnVERlD0oql9
 O6NuvwW7y1UUQSVTt1CBW+p8tIGu+so3oPewJKayRm3t872PAnXLBGckKEJGmeOTwTl5A8Gg/H
 90QdqfS64yuf3Pl/+rtPwQBy/Q1rXDWYg5kF9AAAA
X-Change-ID: 20261218-ui-spice-dependency-clean-d570eb05895a
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Vatsalpatni73 <vatsalpatni73@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1349;
 i=vatsalpatni73@gmail.com; h=from:subject:message-id;
 bh=UW5Nig35kaWxtvu7XUUq0alJAvRUatVKBpBFijdoarU=;
 b=owGbwMvMwCX2jiFB4+HDSzsYT6slMWRrbTvwLsJAkvkqQ+7frfnt7UWPeB9HRU1dm8g0+Zdc4
 nI9hTeXOkpZGMS4GGTFFFlCEy+ff2ooz8fdf7AZZg4rE8gQBi5OAZhI5zaGP1wCm8xDCgy7S7Xr
 fCR93/nu9GZyWcdzdq1hgsNusYpThxkZ2lZY7rCddYrpfcxVqYeJH6666p18mcW6T2LBivkr1oR
 f5AcA
X-Developer-Key: i=vatsalpatni73@gmail.com; a=openpgp;
 fpr=5561D3CFE5311F0E0B8FC183EE006028E1E1D2B8
Received-SPF: pass client-ip=2607:f8b0:4864:20::530;
 envelope-from=vatsalpatni73@gmail.com; helo=mail-pg1-x530.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 22 Dec 2026 16:03:15 -0500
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Building with --without-default-features --enable-spice fails in ui/ui-qmp-cmds.c with "spice.h: No such file or directory".

The ui dependency only propagates pixman. With HMP enabled, migration/meson.build adds spice_headers to system_ss, masking the missing dependency; disabling HMP removes that include path.

Propagate spice_headers through ui so consumers inherit the include path.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5215
Signed-off-by: Vatsalpatni73 <vatsalpatni73@gmail.com>
---
 ui/meson.build | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ui/meson.build b/ui/meson.build
index 39829a2c6e..ba558b7e6c 100644
--- a/ui/meson.build
+++ b/ui/meson.build
@@ -51,7 +51,7 @@ endif
 libui = static_library('qemuui', libui_sources + genh,
   dependencies: [pixman, spice_headers],
   build_by_default: false)
-ui = declare_dependency(objects: libui.extract_all_objects(recursive: false), dependencies: [pixman])
+ui = declare_dependency(objects: libui.extract_all_objects(recursive: false), dependencies: [pixman, spice_headers])
 system_ss.add(png)
 system_ss.add(files(
   'input-barrier.c',

---
base-commit: fed0d8d56bfb507efe66c757cd0b8e41dac3e61f
change-id: 20261218-ui-spice-dependency-clean-d570eb05895a

Best regards,
-- 
Vatsalpatni73 <vatsalpatni73@gmail.com>


