Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49804606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 09:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=S04Jpsrh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi73f-000452-Q5; Mon, 28 Dec 2026 04:30:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xi73d-00044i-8i
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 04:30:21 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xi73b-00089z-Ex
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 04:30:20 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bd8d604435so46237255e9.3
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 01:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798450217; x=1799055017; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=RMxbPx6aD3v2z4jn68Y+ZZ9vqZsp6QKRkcfORZ2piyk=;
 b=S04Jpsrh7HhTNo7wZcsq1L2fUuY5JM7yQSO65zv524pni8x5j6WcZrjfo6ZLDRC9BJ
 vDPZPqtW7rjwuJMleJMtmQIfxN3tEdYRKJdTD+IQW3XRkL0DWSGmPJ7DBwa0p6PN5R2t
 TuZlaGNFGC/RMk2tonYQEM/CYHSIUzwGdPz8+JanrJ7eSxJ0bghOzs+H7Iuc3i0cUW3v
 nEhTEgi3oAP/dv6SjDGcjk91CkZ2QstSINe05O2+D0Ea0eK0ijOzFkjwdGsRDdDaikLo
 +nMToY4ASFOD4RCg3pBXGM/kQLRyJvsdsEhRj8+Mc828z+I/TlzGk79O8rBoSjhrS+cF
 zzsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798450217; x=1799055017;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RMxbPx6aD3v2z4jn68Y+ZZ9vqZsp6QKRkcfORZ2piyk=;
 b=T//qJQ0VAIGTlElkPwTSO5ghWBl9HWEHFon+vXkMOGcD+o+AGAGwBOCPZuEtWkXR3n
 g55cDk3J0b8JrcdZbNJkRakAIb4Y2XewoqeplqLHWnTkOE6LCIddEYcIzmkmekXR6LDE
 svm22SFOAEYAWHnX2CmLGiDbvzaw7xjlwrfhcsLq8JYpSQv7AcWVn8k5bKsoe2hck8x+
 t4M7vgAmUtC8WD5jhaGUHj+tI0s7FwVRvojifw1wSQpMLRvTCP51uwdU7UUz+YfZkhnz
 kP3SOA64h2B2VF6mUvA8Fia4DJ4DUeTxVKttnNibqTPhSZmQwAus4FGMaM0iCSGX+T8X
 Xvgg==
X-Gm-Message-State: AB4q+uEXaeRzo5PMF9vPZSAnKIU+qHgfXRVnyW1KKhf0vGc+WpIyPUsG
 gyGduUNTGtF9Yp/O8dZKwR2Ari+purMLf3e5SjmtD7KQvocwVfNN7xEePrW9dsTK3/vZJioSdTv
 g+sjmGzs=
X-Gm-Gg: AZFdTZfLKIMPH9eXJskTrRWyJ2Rtw1hqi2i0OVWUyljtM3iiMiPijni50b/6mLdOeZp
 tA/0tyDiXf/bDt91vBCUHAeIbDXz6cjxwth+lKD+58AhbOAazBh2OrEMSabB4G5HNMKBH/+V+22
 Y8qWxDRS6OxF/oGzQLK3rDxoGvvIU+u7SDx70e4hI+VUy1voTn7TUr95UPga9hScQPM3XCguOC3
 Agr4v3LshjjmADAHfiJWAjtnhIE3UDEWzXvtlD7LBQjs1SmvKLzgERkZD59NwHKtHT4/mIgTdZw
 Yhn7MFRL8ip3BgTzNH6H7fjeDEHA8gBfhGeGf6DChz5R7LFmLkF5x/oKcJEtsdB+1Y6qKPB5su8
 MxHpDyhzeye4C4mEVqXtqIIlK7LnXynUiojzgHk/uCJAfWWVPEd942gBcMHkBjuhJYNs7AurE97
 si2wpSYrTKOI8zN7j5zv08ppDVj4J07hodRsLQTrkwR4S8N2wEFLUtLTfNVjLJBlDA3qSlK/MQg
 7Fd9vJ7vATTH0Z12u43uTQYCiZPVs6tKw6hUa7ySdmPgrCtzqi7rXmQyC4uElbpXW6KXuf4+rhL
 wbfZ2qcAUZszSxwjtbijBB97qhL9Q7edko98oV5BrFzOtjpui8/xLskQMbcqu3E1YpeW7aJGjvy
 ZNpfDPfa3K6EPDUjxaRMOnMYHJPJBnsXjkML6TRNyJAEFj0ApXhXwOcgj1tPW+mTDG02q1MZvIo
 Ns2G7jtIXygMeIz2qLSjulYH7Degqq3ppcn2IPZku4FsqpSK4TPP/Unv0dfPprRfCu38BTbAntO
 zTwFz71nPt3CFg=
X-Received: by 2002:a05:600c:c114:b0:4bd:cec4:1357 with SMTP id
 5b1f17b1804b1-4bdcf8dab20mr226670315e9.26.1798450216960; 
 Mon, 28 Dec 2026 01:30:16 -0800 (PST)
Received: from satan.lan (ppp-2-86-128-127.home.otenet.gr. [2.86.128.127])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32ab1sm795240965e9.3.2026.12.28.01.30.16
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 28 Dec 2026 01:30:16 -0800 (PST)
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: qemu-devel@nongnu.org
Cc: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PULL 0/1] virtio-snd bug fix
Date: Mon, 28 Dec 2026 11:29:56 +0200
Message-ID: <20261228092958.76882-1-manos.pitsidianakis@linaro.org>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x32b.google.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 
90f510207ed9b3dbef2ac81bd89fcbe0e8b07093:

  Merge tag 'target-misc-20261224' of https://github.com/philmd/qemu into staging (2026-12-26 08:58:35 +1100)

are available in the Git repository at:

  https://gitlab.com/epilys/qemu.git tags/virtio-snd-reject-pr1

for you to fetch changes up to 25a74f1ed854305e0c7dc645d9206520b9aa2b7b:

  virtio-snd: reject period_bytes == 0 (2026-12-28 11:26:35 +0200)

----------------------------------------------------------------
virtio-snd-reject-pr1
-----BEGIN PGP SIGNATURE-----

iQJPBAABCgA5FiEEzFwbTkSgVvOHcB0QdynHcH9+CdAFAmsyK1QbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMCwzAAoJEHcpx3B/fgnQT8wP/j0SVeoz6kXFg13GT6am
gsuaFF7viqL0HgcBBY8h0ch8Zxm38/Y2AesW3uD6oKRPw0bXJUQxg83lX5rphkyD
NOhyArhITn1Tb/BHdeZjIP6Nt0N6KGb0V90dON+Awj7qjWP63nDI9BiLxNmoYrQ0
/En9lYHDZnXN6FLam7FbeT3itt3mKcqALG16b+Mpr9TpETGW+QN0f4ABtAZeA/Fi
+zqETDz1BYO+TJ3UXw8DJTxE2teHVlPmZuUZoAP0HW9w+EETeHYFF3n5wRGYgQU0
HisNtsctZ+zgn/bEKuaGBDuc/q/R+0aQ3g7ikjxtvqkw5CDDLm2+97yh3mAUvV1u
GkTlisF/ce7LnqZulCDqpUpBq1VIt7zyzKf5wem5+qVSYMB8+vhZWwl0/e5VQXII
ANfzLEJ99KTYZC+pAoiXxrORn/TqNQrhnR/RQrKnRodlSwseVRD8bqV23qvbiXa1
GgWBEp3hEO37UDGGDhJpUQQLUjnWToIZhGro/So9rb4+WzWiuJKUO8k/rU96jcGR
WnKR+wnrP86CcBUQXpdQ0wLVNB4uC5WPuGuddOd2cbaDVsDttcl2SsK5+4mTqexk
O04cK3HMoNc85CJ8GaqlommVruuJTrHCI7kXsMYk64qS5D6Y+DNfnGG+cYjvIv20
pe4g4Pa+3tkaBy0vTFQzcCpo
=fJ70
-----END PGP SIGNATURE-----

----------------------------------------------------------------
Manos Pitsidianakis (1):
      virtio-snd: reject period_bytes == 0

 hw/audio/virtio-snd.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

Manos Pitsidianakis (1):
  virtio-snd: reject period_bytes == 0

 hw/audio/virtio-snd.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

-- 
γαῖα πυρί μιχθήτω


