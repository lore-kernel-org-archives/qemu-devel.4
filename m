Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F375B606A684
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QXZ9r18q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvZm-0000n5-NA; Sat, 02 Jan 2027 04:39:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZb-0000LP-1b
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:52 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZZ-0005yP-3w
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:50 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38ab8092b33so13925093eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882728; x=1799487528;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IwZZp4TNaPJlQzk8pfMHatH0FbmPNu78wy9sosLn8uM=;
 b=QXZ9r18qHTNvQv8Izqu+Yg4G8vyzqe6xlH/5e43LAeCp1B0FGoNm9kPcb7NztY77p3
 2deMFRBKkGFSlSoorzvvS7x6PMGN1lV7XtjmBvvTwqxVwbjH2SjghNGiZvjxziuNbkKh
 vJGcnyK3Kg+dWpLqvWWndfHKsrcmRkI2Kugw/4i8KSTisjbLvrV/4d6nbMaFd+yfWpQu
 j2V3Pw3x+I27wu7alqeZeGdvXPPMb/CTuAccAxXFqPp497Aoe7zLAOhNpn7gZFuLhev3
 mP0vFYTc+XwWMutlv8mc0akfmNfnCrmoqtvwyu2kE6gD6h3aSOnJlPRsj8A2cUBga6CU
 fvoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882728; x=1799487528;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IwZZp4TNaPJlQzk8pfMHatH0FbmPNu78wy9sosLn8uM=;
 b=vIEmUWLYrYAYQRZET0DJiYESQrevguH/6HrffDPC6GpsKDJWCEuweNw0bYrGEJR+Y8
 xj+hhhoNdKfu3Hf4PakgD85K3oy6fZ1v2lRv9NUgsRj0Cpu+YvASTnIY0LGX9lcyA21y
 Wr6g4ngu7X3C2/TEWAjeCE1zLW2Q/KKKgAG05BDZfP/8RS555CHdJKHNt8f0+iQnZweF
 OMERpQysqpnky9/usVWv1oHb0QamXIOupSXoE+60R0Oi20GojeXypAcvSezxKz5eN+lI
 4c7t5q5V/o4s9AhIyHnri8pLIRYSPphvQ5hK1dFvuOZ7Ywo5Rksa4Ug/lFOcxtYMS2Q4
 ltfA==
X-Gm-Message-State: AB4q+uEAXTnjCUd2kIwo/D0B6TvUIjW2GbsElHv/TgjVf14S17bUsEt2
 VbwbNrRU0FTKD9voWmrsmOypuXnLvYmviAglfFOI05aJdSixpKkzRMWvPdMlzUMrNk05S4+jNXr
 tpTxCuzc=
X-Gm-Gg: AZFdTZdGo7AgYkfcxxGfnwS/p3cB7eiufRyR25SfBLJjqYVcOxs9VxbjnKrWGSanMdi
 Isg36hXil7Euc9RXh7c6RdjPdwKyUPJk6NguldMo19vIstPx6/z+l/+ta76aId+O7kEWExEc7yS
 qaN3WCH2sg9M3ZeaUBCu4DfIp9uyM4eBlzumbCPEIQOLtt9EAI7B1UOU+Xn8LVTVkU7PYSBd8lZ
 gv1KnZfvOm1oDwhfKmRwMCcO57Pi3xVckgHaMRQEp3D2wUCADuao8C7XA4Fr6L6O/vtnMaPYjSJ
 QXV+Kk1418VPjayoPB9q7yeK6XIyGnDhFD3qByx8C6bnYzL9p3pmSw11cnKhogNPZbjc7oULhmP
 UTQcWTCERXH51BL1MkAVN1+HkpCrekE5XRO6PdiOw1QhkulBgp+206yNZaorMaYfje/cIYdKoqI
 RU5GCJHZzegfN061+LUF0kHgYTlhdnz6uY64b0hu38OIEjYFrAhUp9Ra3gPgURJpMVteSpC+Fqx
 nsFvvPuZmFI8C9impTp9k7IHZbg6F+Pgk9wDuaH1s00erdst1kRQ2hpvyhmNh1DLP+UnPt+9CZ4
 DdEYBN2xdRWo0TAZ3vyYVvv90FNRq2xQItrX2EtxKq5aXfkUf9CJZMc=
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id
 5a478bee46e88-38d19f9e322mr39180704eec.23.1798882727329; 
 Sat, 02 Jan 2027 01:38:47 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:47 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 74/88] tests/tcg/aarch64/system: Use volatile in gpc-test.c
Date: Sat,  2 Jan 2027 20:32:45 +1100
Message-ID: <20270102093259.2313570-75-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1336.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Richard Henderson <richard.henderson@linaro.org>

As 'x' is unused, these accesses are not guaranteed without volatile.
Using -O cleans up the non-optimization cruft to make this obvious.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 tests/tcg/aarch64/system/gpc-test.c  | 6 +++---
 tests/tcg/aarch64/system/meson.build | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/tests/tcg/aarch64/system/gpc-test.c b/tests/tcg/aarch64/system/gpc-test.c
index 0ce0ffea27..eb4e0b63e4 100644
--- a/tests/tcg/aarch64/system/gpc-test.c
+++ b/tests/tcg/aarch64/system/gpc-test.c
@@ -101,7 +101,7 @@ int main(uint64_t sp)
     }
 
     /* Access the GPC forbidden region */
-    x = *(unsigned int *) fault_location;
+    x = *(volatile unsigned int *) fault_location;
 
     ml_printf("Fault address: %lx\n", exception_fault_address);
     if (exception_fault_address != fault_location) {
@@ -128,7 +128,7 @@ int main(uint64_t sp)
     ml_printf("GPCBW configured\n");
 
     /* Access the GPC forbidden region again */
-    x = *(unsigned int *) fault_location;
+    x = *(volatile unsigned int *) fault_location;
 
     ml_printf("Fault address: %lx\n", exception_fault_address);
     if (exception_fault_address != 0) {
@@ -146,7 +146,7 @@ int main(uint64_t sp)
     ml_printf("GPCBW reconfigured for 1GB start\n");
 
     /* Access the GPC forbidden region again */
-    x = *(unsigned int *) fault_location;
+    x = *(volatile unsigned int *) fault_location;
 
     ml_printf("Fault address: %lx\n", exception_fault_address);
     if (exception_fault_address != fault_location) {
diff --git a/tests/tcg/aarch64/system/meson.build b/tests/tcg/aarch64/system/meson.build
index a3cc77c1a0..1b64e6232f 100644
--- a/tests/tcg/aarch64/system/meson.build
+++ b/tests/tcg/aarch64/system/meson.build
@@ -43,7 +43,7 @@ tests += {
   'asid2.c': {'cflags': cflags, 'qemu_args': qemu_def_args},
   'feat-xs.c': {'cflags': cflags, 'qemu_args': qemu_def_args},
   'gpc-test.c': {
-    'cflags': [cflags, '-DLOGGING_VECTOR_TABLE',
+    'cflags': [cflags, '-O', '-DLOGGING_VECTOR_TABLE',
                '-Wno-main', '-Wno-unused-but-set-variable'],
     'qemu_args': ['-M', 'virt,secure=on,virtualization=on,gic-version=3',
                   '-cpu', 'max,x-rme=on',
-- 
2.53.0


