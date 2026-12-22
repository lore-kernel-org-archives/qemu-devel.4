Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D15B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=jggoH/qg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg3Lv-0000Mp-Ro; Tue, 22 Dec 2026 12:08:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xg3Lg-0000Kl-Ow
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:08:30 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xg3Ld-0008ED-1O
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:08:26 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4eff3b8cf92so589822f8f.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 09:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvz.org; s=google; t=1797959302; x=1798564102; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5u8XdbYWesi9TJt+6HVBeFNezhTFUzQ39EW3J0NEtCw=;
 b=jggoH/qgwZHD52cPXp9duABZfLr3edyw88y12wqQEwbcTWabEOgCKgH8E/A7Vv1/te
 eKs6TH/OLUXW1X6d5OyBEDbt4O2sdOpxx9IYrAHd2Q64PMs35bYR46mkcU1lSSNdaUzT
 3BdkphfdgmCOPOJdPIk0JoEO0kidPEYKAL1ph+FQ4Dem0p5vxKkmBgZKjKB6+ANLlHYa
 D5sMB5GuQe0CCTkJBwb7G3VjGCz5/azfRMic4VNctXSuVXYUgYIQDx5EQgfKafH0XboA
 U2Aq1rYPGRI7DUuGJxvDdVzqcI16ZKJSeUsSCpcXOedtfO4UFovGAhjPEiJhSf7IIoi6
 cbJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797959302; x=1798564102;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5u8XdbYWesi9TJt+6HVBeFNezhTFUzQ39EW3J0NEtCw=;
 b=tCtBF0BzUzGyNzjfjmNrhVZN5eQ4JX9rGcxYH0391DO1zTw4NjlCUX42CIoKbvVgeo
 CZQxWR4KTU7WU/b20TO6jILs9N28PTk93syRXKKIaa98ajQIQ69DeE88nor2vYsmulb8
 YdMMmdkasLnSSHtcirfHjsjk12HS7COkktQQN0/MFeazxkJ5T1mZ4gwv1k/XvvqTBPaL
 Uca6jnI2BRIA5MzTc//upk8YHZeGrLG7ZSzSKgeEOJfqcFvyiTYk980w7PZMTpXEGdGR
 ytKqhyZHSFEg19fVgNCa+3McrHpACbAly76jYXALhkQcGp/Xs3lbj9uGr9X8NaZO4NXo
 PGGA==
X-Gm-Message-State: AB4q+uGCAOEjfN/pE260o6SVkYNEZXKLqA810UOfDqTfhE3iKzcrUndR
 +i3Kwf/XCgq1p8rFqwCY+GoxssVWJKvEH79U473KArP4U7lS3Xi7FZGxJlZdwVq+A69zW+w3b8J
 Fivo8
X-Gm-Gg: AZFdTZcqoouWSTC1hjaA2mewCcYWq+jaIQ9RB+KYDOgiSDHh7pyImhaPyjV/XXkjmMo
 CLlQff3cTs7rWSBzZpXuGDWSu622+UBxPAoSrbGZHkMJyyC99Kj51sUipSUFDw9lLHt75XlGpd2
 ANK3qNPpkQaJneMm1zRmapNpqrZ/8OFnzUNjrVOQ2b+kTHc0HpncipqLIY6nnxd6bfqqpN3p+rv
 YMmVq9oPXBwlPraRLs9P5X0Vx7DqYP1xHDOVUB/+ucArFGxXZ8HfokT+0SG/aIY6dfB2kBBHhyA
 Erorl8Vw0sS6D2dTQAWvhVFaRfAkKFDTFknmo3oCRBOmDXNVMkWgZZt4jmJ8yz76L3o9QM6aNP3
 2GEJJU7VORqBKpsE0grTEUyocmlZJY2dWpqsmUhl3Y+faIYml/aFh8EjOmCu9Fv6mQzZY5cEun/
 gQRBn5nCY/MOZukIKg6SRQXShhkSScaPjXbcDgxrkLO/lCBA5CAvO4SvJ1Hhv/vODbKmAXg4aRu
 f0MBlCOYCB8kOnlnrer9Ror+OjtVoTzIO/i6EXoFJwWLT8wqga4mil8iJ2tzIq4WxU6M55yRnrd
 5zuJh+l9oWev6maEkMHLroaxBjv8OKLtQk0z/n19tAoJfdAZ
X-Received: by 2002:a05:6000:470c:b0:4ed:d73d:654c with SMTP id
 ffacd0b85a97d-4effb7b54cemr5426921f8f.8.1797959302270; 
 Tue, 22 Dec 2026 09:08:22 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:70b2:2911:8ca9:58b0])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef9d2c7288sm20250362f8f.58.2026.12.22.09.08.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:08:21 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: qemu-devel@nongnu.org
Cc: den@openvz.org, Peter Xu <peterx@redhat.com>,
 Fabiano Rosas <farosas@suse.de>,
 "Maciej S. Szmigiero" <maciej.szmigiero@oracle.com>
Subject: [PATCH 0/2] migration/multifd: fix a source crash when a file fails
 to open
Date: Tue, 22 Dec 2026 18:08:17 +0100
Message-ID: <20261222170820.986978-1-den@openvz.org>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=den@openvz.org; helo=mail-wr1-x42c.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Saving a running VM to a file with multifd crashes the source QEMU if a
multifd channel cannot open the file. The VM is lost instead of running on
after a failed migration. We hit it when libvirt enabled direct-io but
passed no descriptor opened with O_DIRECT.

Signed-off-by: Denis V. Lunev <den@openvz.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Fabiano Rosas <farosas@suse.de>
Cc: Maciej S. Szmigiero <maciej.szmigiero@oracle.com>

Denis V. Lunev (2):
  migration/multifd: fix a source crash when a file fails to open
  tests/qtest/migration: test a multifd channel setup failure

 migration/multifd-device-state.c   |  5 ++++
 tests/qtest/migration/file-tests.c | 38 ++++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+)


base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1
-- 
2.55.0


