Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63316606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNARz3Oh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgNpd-0005rz-7x; Wed, 23 Dec 2026 10:00:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpX-0005pV-L4
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:39 -0500
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpR-0004Jf-Rv
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:39 -0500
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c530a7692bcso235109266b.2
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 07:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798038032; x=1798642832; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=WN1rCG6mClYmHNqS52MkrcTgJAqMF/VV1B9Wwnzg+8o=;
 b=GNARz3Ohs2STI79Z2pHDgqBV2bU43z/mjw/EN7u55WGGWnsOZmWFpTdXIc6F3ks3Dr
 sO/wvZtdQSlQH1oYUz8Nw4bSZvuqMK6k43j12XHB8pqWZiu2ThdoOjcP47L2O6SQtXJz
 r9sGs2Z1/piqFYK8A8Cxt5hW7uG09e1Kqz7uFiU/BZ1ONiVa7QzvraJsNnBU9+g58O4l
 fr7xdhFkj6B4NxhHrb6ch4u8qtI/nSpJFW9+jVepZybA587+yswwDyNkpIk790ALmmQP
 6sne4SgGN0q+fMaaRP41JbxAamsVfz0BXEijQZt/MJjM5QIvP80CZiTLJwIPIulBCccT
 o5QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798038032; x=1798642832;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WN1rCG6mClYmHNqS52MkrcTgJAqMF/VV1B9Wwnzg+8o=;
 b=Y3H/v46OktjSUKqNfajHPpcS+1SLJTtcrdOhG4mKzNMjE/PbpYK4A0cQy62Y96pJyV
 4jm8zoSFhDgAhh6Vaafv/DSsEa8NVHtpIYXyLlvfsJotBjov0Cu1E8Kn8oew8dkxJcef
 u8u55/g3Zke8ubkSofww0ghL6d3e1s7ZiWlSPqtRMjg8NSHDs2zL42xGXsUzs5NlmDIV
 kc2xYZAuvTYBzNbegGV3ScWi//Lbr5NLzZpWbt5+pLArD6fpxKxHRjM4F7t1Fdb7PuZr
 4ej7zhZoXz8EjTbvLtGNDji8G3GobK3w5zDpBwxRxG4tAp+IXa22HSTrj8AVhQslRSd1
 pDvw==
X-Gm-Message-State: AB4q+uEvtEGGpahAK0XomrBa/jOnT6dCSztGe922xW52cvx/NIaR1VKH
 QJuQFX6vgxww43imfckNNpnX6ziEoPsRovcfLogScj5GZNIgTiMlqWZVvzMWHbPRALI=
X-Gm-Gg: AZFdTZc7x8AuAUnnax5POgIqT5IAxAO21gzb4VIktucbGto9qNRoY94pdeXfz2G8R42
 9zDHLcsH841cqlCGqA8Gxlu20U+Ha0JHwChgJQTs7IsImJqej4xegWFMkIBw6OOWRh2SX5sqsr3
 0oaZU3RTB8+96z17RXW72NgF8ppfIBmYkTAdGSMe4b7t1jzeXtA/2ylDsjScsamN7gaDvAAhSOx
 zjDp6uZYKc4CrwFFCd5mVOklEmAlM7hjAb2CHcmvURqEaKj+6f96F+EBqGZggmf/bkU884F5ULj
 VMREW00dqRCDbD3w+jU9u6F7wq+HsW1vH8Jb1ISkSqIfk+h6D5dAZwFXBEge2Yr15bsrpQU4rh3
 2cYi8b8HpK6rXWpfExqoRWf1VgD/XD+IUBCKl0SRl0W34gQorCjfZPkFMdL6MEezws/xm3lBTJi
 l6N0dj6z9AUOGOdmTxwkiP7BNoHFCWlWp7KfHDriFNUs9GC5Mzz9QxSGuYYxNtO4t/UQhzVXTIi
 JPdxCp6UyrHI6BCkkEssQeZ9TKrbugO2LAx3GBQVpC2vJ25XDwAF6BIARdaLAXdO2v3qC+6yCwW
 FoG956S1CAJka3NmGIPDVunthoYKTAu/p7+YSWf2p3uhjyVKf6/htxxjeVT3TPxrsi7vBEzpwh8
 z1v5AGftFXq6+zRL133Z+OWfX8HoRfam5s79tDM6P7PeL1ZxadY1ep8K14vb8
X-Received: by 2002:a17:907:2d22:b0:c55:678c:5cf0 with SMTP id
 a640c23a62f3a-c59ea80202emr412468466b.13.1798038031099; 
 Wed, 23 Dec 2026 07:00:31 -0800 (PST)
Received: from tulp.my.domain
 (2001-1c02-1a15-3000-2727-f7d1-9628-aa81.cable.dynamic.v6.ziggo.nl.
 [2001:1c02:1a15:3000:2727:f7d1:9628:aa81])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f2c9dsm328658266b.32.2026.12.23.07.00.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:00:30 -0800 (PST)
From: Roman Bogorodskiy <bogorodskiy@gmail.com>
To: qemu-devel@nongnu.org
Cc: Roman Bogorodskiy <bogorodskiy@gmail.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 qemu-block@nongnu.org (open list:Block layer core)
Subject: [PATCH v4 02/10] iotests: fix default QEMU_PROG on FreeBSD amd64
Date: Wed, 23 Dec 2026 15:57:33 +0100
Message-ID: <20261223145742.35177-3-bogorodskiy@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261223145742.35177-1-bogorodskiy@gmail.com>
References: <20261223145742.35177-1-bogorodskiy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::632;
 envelope-from=bogorodskiy@gmail.com; helo=mail-ej1-x632.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

testenv.py uses 'qemu-system-{arch}' as a default
value for QEMU_PROG and it obtains arch from os.uname().machine.
As FreeBSD reports it as 'amd64', normalize it to 'x86_64'
to use a proper qemu-system binary by default.

Signed-off-by: Roman Bogorodskiy <bogorodskiy@gmail.com>
Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
---
 tests/qemu-iotests/testenv.py | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tests/qemu-iotests/testenv.py b/tests/qemu-iotests/testenv.py
index 53c9b5d196..20595e680f 100644
--- a/tests/qemu-iotests/testenv.py
+++ b/tests/qemu-iotests/testenv.py
@@ -171,6 +171,8 @@ def root(*names: str) -> str:
         arch = os.uname().machine
         if 'ppc64' in arch:
             arch = 'ppc64'
+        elif arch == 'amd64':
+            arch = 'x86_64'
 
         self.qemu_prog = os.getenv('QEMU_PROG', root(f'qemu-system-{arch}'))
         if not os.path.exists(self.qemu_prog):
-- 
2.56.0


