Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4443A606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=OrqYBch0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgldc-0004Ou-K2; Thu, 24 Dec 2026 11:25:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xglda-0004ON-Kq
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 11:25:54 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgldY-0004sf-UO
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 11:25:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798129551; bh=Ly4E1suRH0t9Pw+kCbh2f0KtqcyUn1kjrAkOATs6//E=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=OrqYBch0VDKjZXw9741wM9o3ZdhHgkLqG/mb29QR7xIAi8JyHTr+YuF/UjWt0UxFp
 mK+7ERqBVunKDFhGtQskeWjwgqfBQ5wLMjLiDJsdCXQpguYCE7STK1AuNOQr2pTXze
 V2K4AowU8nG415HZilxabwiPerJhfGzYqGOAgXdY=
Received: by be1-6.in.mailobj.net [192.168.91.16] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Thu, 24 Dec 2026 17:25:51 +0100 (CET)
X-EA-Auth: 46cZWBCqXhdX8QevLWSrksxKkK+6VK8YVxODXHr7kGnn5vt5HLK5k4i3rMVFg4ZUCvgtyAeaoXZxuFnKB8jYQTkFqcuv8q7Z
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 14/14] docs/about/emulation: pin the Lorelei release used by
 the dlcall example
Date: Thu, 24 Dec 2026 17:24:53 +0100
Message-ID: <20261224162454.29493-15-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261224162454.29493-1-philmd@mailo.com>
References: <20261224162454.29493-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.15; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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

From: Ziyang Zhang <functioner@sjtu.edu.cn>

The dlcall example resolves the Lorelei devkit version through the
releases/latest redirect when it is run. The commands in the documentation
are fixed once a QEMU release ships, but the redirect follows whatever
Lorelei publishes next, so a later Lorelei release that changes its tool
interface or its archive layout would break the example in every QEMU
release that already carries it.

Fetch release 1.0.8.0 by name instead, which is the release the example
was written against. Newer Lorelei releases remain listed on the releases
page that the example already points to.

Cc: qemu-stable@nongnu.org
Fixes: eee8e58eed45 ("docs/about/emulation: document the dlcall plugin")
Signed-off-by: Ziyang Zhang <functioner@sjtu.edu.cn>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-ID: <20261218073640.487649-2-functioner@sjtu.edu.cn>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 docs/about/emulation.rst | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/docs/about/emulation.rst b/docs/about/emulation.rst
index b404c5c5e8eb..d57a558aefb0 100644
--- a/docs/about/emulation.rst
+++ b/docs/about/emulation.rst
@@ -1154,8 +1154,7 @@ one for your host and unpack it:
    # ARCH is your host's architecture: x86_64, aarch64 or riscv64. This example uses aarch64.
    # See https://github.com/rover2024/lorelei/releases
    ARCH=aarch64
-   VERSION=$(curl -fsSL -o /dev/null -w '%{url_effective}' \
-         https://github.com/rover2024/lorelei/releases/latest | sed 's|.*/tag/v||')
+   VERSION=1.0.8.0
    wget "https://github.com/rover2024/lorelei/releases/download/v$VERSION/lorelei-devkit-$ARCH-$VERSION.tar.xz"
    tar -xf lorelei-devkit-$ARCH-$VERSION.tar.xz
    DEVKIT=lorelei-devkit-$ARCH
-- 
2.55.0




