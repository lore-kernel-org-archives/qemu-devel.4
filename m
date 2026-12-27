Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403C9606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 07:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=SX6EXA1P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhifE-0004Ec-3b; Sun, 27 Dec 2026 02:27:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xhif8-0004E3-Fi
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 02:27:27 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xhif4-0000O7-8E
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 02:27:25 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4f154008758so1499377f8f.0
 for <qemu-devel@nongnu.org>; Sat, 26 Dec 2026 23:27:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798356440; x=1798961240; darn=nongnu.org;
 h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IAAa19iswoHoQJf6GTT2Q0+6yMjxMPJWzIrzD6d1fzk=;
 b=SX6EXA1PvT9KHhZb7nvoE18trxEPTFBcsgfAYxQZP0yXMaXAwq1iTi1i0j80EY7nmS
 e8kJdqSzF0Ylu1pu8GEmKV9w0EJjoO8kqGVleluBZjRoC15qas4UQ+Emqej5hMjmi5zu
 Zr/YqoOitfs6C64uIRPH+plncsipvhOOCLjfs3hmh4whlqq6RAbrzlF6LktSuK1T+vC6
 fE/I/TrvanM69/zMtkNC7V+vNZir59JTxsxcUVIIv/aElBMsJCFXn03L3trX+n9gXP9u
 IV/r+0pRuO2p8cU0lSaiHJwIxZ5DW4uqw+pLigZ9w8QTjS7qojxSN+FQlSgAGDdQNQsG
 Ev7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798356440; x=1798961240;
 h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IAAa19iswoHoQJf6GTT2Q0+6yMjxMPJWzIrzD6d1fzk=;
 b=E3HZURCcFH83w/4snoyIalGOVEBMUq+j+OT3consrGUx/OP69t6+Ew1iIiRmmzY6OB
 YLww8jBki77hp6DfctDfeej+UmtLj9IFPgDsyzjpSab0zqxUKGAw6+FWVlhF4KP2snIR
 BxrujT/1TUEP5M5LgJjgymWIeCKpROWtLns6JKDq0koLz3YUqpUXDoFDRWo0DJM2gL/X
 nvnYZ+paUqW2u+5OsoPiyhY4iJz5xfB8QeKChsHuFpi4Q1s6nCh5VIydxRUZtpFkBqfm
 OAdWS2l0LphFM/SiTZWEYECxhNMEs8J5wq2JgObJFQ+MqhOmd65U6/QYkd0VO1kmARA7
 QzhA==
X-Gm-Message-State: AB4q+uHWkPFkxCPeOFWFjROEzcH0Qa0F5YulCxnNCUyXYCRdh4MePQxL
 qwEkhvfAh6BQWgIO+NP7hTbGsghELClPHlGF0bDxYhUl7BgmFSilpl9k2LVzRzUwdXkLHy1+bKm
 BUrXHTz8=
X-Gm-Gg: AZFdTZd1Tm3GtE9gtXDGSp9V4dfr4O2kWFUosyljY9cuYwxDiK39Wclji7WIaZAfWW+
 7gKS31tXUqwVYu3mQ71pBCdRDxvIh6PEQPIpF/fCDUY85Y5naLGAtCKR0SDvEJZWr3vsVIcPhEO
 Vvx56GYduLtrTbSFG6qPAsbqU3Wt6OvznTaGuMVzMpX0Q/YsGduKuWvaZQJjDZp61oeJjExLL3Q
 ZCg1hKzx9vyFqn4oel6CH09oDN58rfH6Fhw2fD7KggFgZj6fX1G9AIrZCAw9YBFCj/O1udSQ3Fj
 9aBxCWKQXtGYcmsHHMhyRAS8nN75Qln8Q6bUJWAM0T6607tuXT2f42dZnWorll/lSyFqjqnwmJb
 HlrlJxhuHrnisbX5bae+g1Ui/RF+Ro+oqQIRmrl7/tqN6CA/FSx9lcwb6dxJBJAxYxUZymLDz0J
 OPMYu5e1bgSqPMcrfy+A+05lMbsYe6tO4MSGhLOV88Kyme+ZuCnl+rVh048knVJFeCbpeLqk/4v
 1BjpThpvGEcosf6QkqUEhpxuIWcM9tG0RJ9VurZ9Yxk7kSHXospAlW6wL46lRX8S8fI1FMqZWeX
 NUtCW+xGkAjhr+he8bGWyGoelVLYlQzlH2rflNhwM6+pyBQeHQJqd4lSTSM8+A==
X-Received: by 2002:a5d:59c9:0:b0:4f1:5911:a30 with SMTP id
 ffacd0b85a97d-4f159110e28mr10405871f8f.31.1798356439754; 
 Sat, 26 Dec 2026 23:27:19 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef7e07b22fsm52317463f8f.44.2026.12.26.23.27.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 23:27:19 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH] target/riscv: truncate vector load/store addresses to 32 bits
 on RV32
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Sun, 27 Dec 2026 12:27:15 +0500
Message-ID: <179835643539.875759.8883092922731268637@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wr1-x430.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

With an RV32 CPU on qemu-system-riscv64, the vector load/store helpers
get the base address from the GPR as a sign-extended 64-bit value, so
a base of 0x80000040 becomes 0xffffffff80000040. adjust_addr_body()
returns the address unchanged for RV32, so the access goes to the
wrong address and raises an access fault. Strided and indexed
addresses that should wrap at 4 GiB are also wrong.

Scalar and whole-register accesses are fine because get_address()
truncates the address to addr_xl at translate time.

Truncate the address to 32 bits in adjust_addr_body() for RV32. This
covers the vector helpers and the hypervisor load/store helpers.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5281
Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
---
 target/riscv/internals.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/riscv/internals.h b/target/riscv/internals.h
index 2fa4abc..fb20cd3 100644
--- a/target/riscv/internals.h
+++ b/target/riscv/internals.h
@@ -216,9 +216,9 @@ static inline target_ulong adjust_addr_body(CPURISCVState *env,
     uint32_t pmlen = 0;
     bool signext = false;
 
-    /* do nothing for rv32 mode */
+    /* rv32 has no pointer masking, but the address is 32 bits */
     if (riscv_cpu_mxl(env) == MXL_RV32) {
-        return addr;
+        return (uint32_t)addr;
     }
 
     /* get pmm field depending on whether addr is */
-- 
2.43.7


