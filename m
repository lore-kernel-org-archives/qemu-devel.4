Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1BC606A682
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 09:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=n4m11Hoa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi73k-00045p-KU; Mon, 28 Dec 2026 04:30:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xi73i-00045I-9Z
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 04:30:26 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xi73g-0000EU-Ko
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 04:30:26 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bf379eea15so3265845e9.2
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 01:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798450223; x=1799055023; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=X9D4kTN1GwlXzPmcDMp4AnE0DmrsvxQyd6rO5btO9Wc=;
 b=n4m11Hoahl1926AIq28gcA1L2SjW/vnxWV1eInYNN+/l25rOqnDleFiY5N1B8YZtXK
 7Ki9GjxGoyKegCAgWzI2T7AEqmrpj3nwrW8F9FFz7qqowUrIB1I7mN6Lu7NMX57vW/Fr
 KDVNGh9EE+lhGOWBm9xzrqh2/b2nVlZPjGQpOui4YtYHaKNCdYoQdefOmmEiV8HfcckV
 1y4wvoErGmVrsIfTwlg+8ddRm7a2pSWpZ6nRFJujCxWccs+Ij7EEwdwlaM+WX6O2SnFT
 uLg7H3Bv+GxtEd5UQ6iCVOq5ZKk2jpV+o38efbqhZgBvnYXgkjofhJC233z0QxYUO5qP
 +cyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798450223; x=1799055023;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=X9D4kTN1GwlXzPmcDMp4AnE0DmrsvxQyd6rO5btO9Wc=;
 b=e8ImYiLMTpz42yw5F6DwtJmKCsvpGmWATf9veW3GsaYfi4qpCwMdV548i0YGDxoxgv
 X9k0vDp7W/P7wod02qfJXgCFtfD8Euh0Vt88hBT7gh5gLanJpAsNQHP1QT7Erjlq2jtL
 dAPan8ufK1OFl8ze5VGyErqHCKaHLPOabcLr2x/JLsCT60g1A5NOqoDRd3IxwJnmTdO7
 ua99L4IzwqEOlRpcXtnsiyEMhi+Ol222aGdcg3XtVJvkRCXkXIRxVb01ZAcGwwTpljhy
 kCLS9z9T8v8EXs/ORwYWNkRhmXSrCBzDYvhzDO2BVp5OlPdolnh+ZKYN0wVFu6wfqsEn
 1qnA==
X-Gm-Message-State: AB4q+uFvgznNkF3Z6B22X+LIjIE9HojqmRftQe+QTuTL0JBIO+WdJJD5
 NEyKvxIQjGPbnNSTAwBzbSldN0KSDzTYD2mU0JXJX4J7WF0z2OIGX0svQ8UBmXq+ZJT8wwW0Q3L
 x5EZsgpI=
X-Gm-Gg: AZFdTZcswE6xvawz/3rA5Kv6yyTSP3wxnTwrkphzjuOSgmbzyycXwJv1cgqLFi2GV2I
 93/dbMRDyghaV2az2S8ZhZ1qCaFLP1SAWGy67VAMgKaVyZPqnd0Ngbjd2DBLdZGNy7vPBSycXRe
 5bJCPZSvpElxXc5T+tcp+VbsHkfxmyGVrNhokeR0VHWJiu4phoxDygbt10J/2qkam1FeVh8x3FN
 jucoFA00fzVVOUOhhCxWBGeVJwMSFHmu56ePyScNXwV+BzYc2yJhJRAaHSsMq7DADnZ5LZwmjD2
 hs8DlIkMOAfYyRcSOvfGOL6Nh4CLFbhAs9BS7uHjmgBoOelRU0+z2rqchD4EzrvO1IyFXJORmUX
 375XXC38wsfbNerg/ep3UxcN59ShVT9OTtrsufmSFOgKY4Xrf9kpjQmhtf66D48EyWxEHnCA74e
 hXNFkT8EcHhNDayv0s0Mea68YCcks8BaLh/K2XL6DX2OLmfuDi8weSxvXAzTHzcxyW2s1oNe91I
 uDgUhiCJE+lV2mvUvvZhvqjJIxEQKUQh6LBmEO83Gczzu2m1OmNfklwgD5Sq/mysoZNhlpGc6fD
 t5JACIDM9aIpfu4DNhuPrMtL4cLN3GPLER3f9yAlsCnGhYq7TNmOfRt13o2wIESvertS/oR1oDz
 jr1F+U91p7Myotlzns3KxkuUkA2ry1eFSoYbcAoS+2dlGWkVa21oqEvMhc6lOYxHUEqJSs15lT8
 /EHD59VxNiAXPf+glMY9INJfDK0i5h+ERFTRCqR7oKAoUc4plaGcmSBYLgJUYBsvaH43rtdzS5q
 0lkF6hE2rAoA40=
X-Received: by 2002:a05:600c:3baa:b0:4bd:d328:83d4 with SMTP id
 5b1f17b1804b1-4bdd3288777mr268250215e9.3.1798450222641; 
 Mon, 28 Dec 2026 01:30:22 -0800 (PST)
Received: from satan.lan (ppp-2-86-128-127.home.otenet.gr. [2.86.128.127])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32ab1sm795240965e9.3.2026.12.28.01.30.22
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 28 Dec 2026 01:30:22 -0800 (PST)
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: qemu-devel@nongnu.org
Cc: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 Jim MacArthur <jim.macarthur@linaro.org>
Subject: [PULL 1/1] virtio-snd: reject period_bytes == 0
Date: Mon, 28 Dec 2026 11:29:57 +0200
Message-ID: <20261228092958.76882-2-manos.pitsidianakis@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228092958.76882-1-manos.pitsidianakis@linaro.org>
References: <20261228092958.76882-1-manos.pitsidianakis@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x335.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes: 9a0f03f81575168283e56dab51bc0f0a13894092 ("virtio-snd: period_bytes divides buffer_bytes")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4998
Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
---
 hw/audio/virtio-snd.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/hw/audio/virtio-snd.c b/hw/audio/virtio-snd.c
index 750f9b961e..c39d0299b1 100644
--- a/hw/audio/virtio-snd.c
+++ b/hw/audio/virtio-snd.c
@@ -380,8 +380,9 @@ uint32_t virtio_snd_set_pcm_params(VirtIOSound *s,
         return cpu_to_le32(VIRTIO_SND_S_BAD_MSG);
     }
 
-    if (le32_to_cpu(params->buffer_bytes)
-        % le32_to_cpu(params->period_bytes) != 0) {
+    if (params->period_bytes == 0
+        || le32_to_cpu(params->buffer_bytes)
+            % le32_to_cpu(params->period_bytes) != 0) {
         error_report("%s: 5.14.6.6.3.2 period_bytes MUST be a divider of "
                      "buffer_bytes, i.e. buffer_bytes %% period_bytes == 0. "
                      "Got buffer_bytes = %"PRIu32", period_bytes = %"PRIu32,
-- 
γαῖα πυρί μιχθήτω


