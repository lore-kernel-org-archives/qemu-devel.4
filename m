Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7CF606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TAhKaRBK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg2EG-0000AQ-Kq; Tue, 22 Dec 2026 10:56:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <a.munoz3327@gmail.com>)
 id 1xg160-0000f4-N1
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 09:44:10 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <a.munoz3327@gmail.com>)
 id 1xg15y-00071G-Ik
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 09:44:07 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b8f37c79b2so8897357b3.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 06:44:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797950642; x=1798555442; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ooV4xd2iob0WZDWi+5mxubcG7E/He8RjY28pohplRAw=;
 b=TAhKaRBKi5DpCTDww40dd/12mlX9pfFUyQJmuorSuAm/ThmfIHhu0uRxsKZbrHYwkf
 iPxcSHTU99+CROfBEl0g0Jws4RnzaUssbStDjco7XyVFxQAZELporUz4e8gznIY5ygMG
 +rerZRcYCkoCC9G7IIaAX6mcx8TNX5Lkcex1gwb+mPswSIAoO5yb2mKr1IAsJjSgf+Vi
 i9VwX6qoTVmbmIIo3plbxQja4d1Jh3xDpDlSQidDvdwkhJ6nQWDRNDOc4vt1BY37vvUO
 X3u5zNTHU+cJoNk9ocD0kjIpbBA23S+fk/irQReJWhEa5fk8T8zwBDuGCmXsXYc4JVOA
 K/bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797950642; x=1798555442;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ooV4xd2iob0WZDWi+5mxubcG7E/He8RjY28pohplRAw=;
 b=A6ZO5xxxqntbLGnSN214GPFMpgBwX+AS4tGful2aTQaI3H4DuxnATcr0KVQ4GxX7xZ
 2eXKb+bh0cutr1AQa8hllsMuKS3aVR77M9ipojzQSLb1K9T9lFSgScbi5XYL4vhD4k2W
 NWuZcoX7M6MrE7x/pAi1eudrKlgEhyVCInbC3ftBpEBQdZIsvGO8Ph8rKkfjs7B6iTxc
 SGLIbIGYknWSTfsPpZuvIKEHGNcB46LrA0Qr4vhPxgN78tF3KXi/icS/K/jYTvHi6Vin
 gLduqFy4DElz54rJD+pBrLdJCx5GU4Q57GWPhhAAVp0DO8Iw6qlmWlDtaGoBT5dRo4dQ
 fGhw==
X-Gm-Message-State: AB4q+uEvywFoTs+VFbdCatNfuGFVWqc14RbPgyKuvPAa8dWIUSKsiJEb
 2R33u6fgK93RZYbo8jp5/+qem1B+E02aC7cIL9Bc7AJpU/QL2eUxkOOhw7/WBpXm2CjVXw==
X-Gm-Gg: AZFdTZfsKHb1wIDnzvHeo0XEND+Iz140BT+UOxBbyzX+zpW8RDIO+7rEtQQR1iKIi1g
 JLSGprZ1KlWKbVgRslGyS+xXJe7RH4zWJ8VaXbmnZgd973z58MolhnElqi+rcsgliR8dBLeof0q
 CPWDu13xzsYCeMhArcGoc1zX81XwuvtuieNAWAo0bWN4Xc0557yyUdBa7Pl/qtosAMfhiigNHLo
 wBFlvxhGbLb/nB4SKsL2k61Z9VY192zVTtIJIyvZvKbWEG3AJgapHYFgeoZ48r5FSZMkMLHFXqm
 8uVQ/eihQT+gGNeuNl/6vTtkY5QDQVdhLHtiDlTw6hOkQ38tLatsFw2iFMirwDeqQ369fRIzC46
 x7U8EAV98VsqXxCW+n12dc5c8skuPlt1T0Qn7Rg2dqt6Hwsa4n4rwr15xuwc5BsvROVluRnz5px
 tu23Yd4dAWTI7el7n/lLv0Fxjm7G+pBtGNBfhTFd5jynlnv9R0yx4tJN1cYbuxd/+UGxdYCrSYX
 0TobnueYgxBdThSMkJrNd6Wbi7cJOM9lVsSVq8zUUB9PM4bBTY3Uaq4yWATdp3cngnLPIq8mBNg
 XoEbnC2UFALQMijc+mSDGTaBXbMowVzmWf/IStKKMIM8KcKQ0uorhxMpgipWj0bmniaFl+YnagT
 NKriDOdD0T3qOAE8cLdvJZdCKH3kXNRE=
X-Received: by 2002:a05:690c:3690:b0:8b5:4c82:4741 with SMTP id
 00721157ae682-8b911a2a5d9mr13446347b3.8.1797950642343; 
 Tue, 22 Dec 2026 06:44:02 -0800 (PST)
Received: from localhost ([2001:1308:2d44:7a00:d7a:6344:b169:fe19])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8e2eeafb7sm47705047b3.33.2026.12.22.06.44.01
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 22 Dec 2026 06:44:01 -0800 (PST)
From: Ayrton Munoz <a.munoz3327@gmail.com>
To: qemu-devel@nongnu.org
Cc: manos.pitsidianakis@linaro.org, kraxel@redhat.com, mst@redhat.com,
 Ayrton Munoz <a.munoz3327@gmail.com>
Subject: [PATCH] virtio-snd: check period_bytes is non-zero
Date: Tue, 22 Dec 2026 09:43:22 -0500
Message-ID: <20261222144323.26979-1-a.munoz3327@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=a.munoz3327@gmail.com; helo=mail-yw1-x1136.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 22 Dec 2026 10:56:43 -0500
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check if period_bytes is zero before checking if it divides buffer_bytes.
This avoids undefined behavior when computing buffer_bytes % period_bytes.
Without this a virtio-snd driver in the guest kernel can crash QEMU with
SIGFPE on x86 hosts.

Fixes: 9a0f03f81575 ("virtio-snd: period_bytes divides buffer_bytes")
Signed-off-by: Ayrton Munoz <a.munoz3327@gmail.com>
---
 hw/audio/virtio-snd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/audio/virtio-snd.c b/hw/audio/virtio-snd.c
index 750f9b961e..69f2f19fe4 100644
--- a/hw/audio/virtio-snd.c
+++ b/hw/audio/virtio-snd.c
@@ -380,7 +380,7 @@ uint32_t virtio_snd_set_pcm_params(VirtIOSound *s,
         return cpu_to_le32(VIRTIO_SND_S_BAD_MSG);
     }
 
-    if (le32_to_cpu(params->buffer_bytes)
+    if (params->period_bytes == 0 || le32_to_cpu(params->buffer_bytes)
         % le32_to_cpu(params->period_bytes) != 0) {
         error_report("%s: 5.14.6.6.3.2 period_bytes MUST be a divider of "
                      "buffer_bytes, i.e. buffer_bytes %% period_bytes == 0. "

