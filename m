Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E30C5606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=SkVTiZgR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=b1LdfnOB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=OInprx/o9XcvH6I9hioCkP/86K2fdtxfTCzQOYIBfBA=; b=SkVTiZgRV0LUrOodWBaZEX
	R13murHO095u0RQTRhBnFjbUVaCUX/HaNJG9B+hHoOWCN0e83puMqWmg65uwU/fRxY7fjrIECPB+w
	w2owEwsyeDFwm5WkAFy7pvNl7dRcAZ3Jstz1bueko4MqookqmogrPL4dmKhQTWYlWIHLgA5YuqPfd
	XRzIF2EXg47atk60yHam82m/IpkDG5K9It8PftK2a3qKvk9vlLBxUr7syNEj8EKec+i3Wi4jl2uqg
	Ql6ndYGeQiAX6jMquM4flJk6+jglbojwvMdln7jHT6MtxpnExid4kPHCtpzUwH9rjei/2ebzGj1ek
	QGjW2meEW3Sg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xic0h-00067A-2l; Tue, 29 Dec 2026 13:33:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvp-00053Z-Ma
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:25 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvn-0004qV-My
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=OInprx/o9XcvH6I9hioCkP/86K2fdtxfTCzQOYIBfBA=; b=b1LdfnOBfziaxtD
 AddrcedD6MigY62FrSoTGeqjAmc5IymOUPXvKp1YZdYS0iUelnvSkahUwPo7TnrcdyLM8556hQQd6
 tuFUeyoSbP1+c8OSjRUUonN7zJzqkBeA3KP/fwpY25LePOfbP8sa9lbim/G+FXNnPx37Q/h+ci9aB
 GQ=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 47/56] target/hexagon: Widen slot_cancelled to uint32_t
Date: Tue, 29 Dec 2026 19:33:02 +0100
Message-ID: <20261229183312.27880-48-anjo@rev.ng>
In-Reply-To: <20261229183312.27880-1-anjo@rev.ng>
References: <20261229183312.27880-1-anjo@rev.ng>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=94.130.142.21; envelope-from=anjo@rev.ng;
 helo=rev.ng
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
Reply-to:  Anton Johansson <anjo@rev.ng>
From:  Anton Johansson via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Needed since it's mapped to a TCGv_i32, otherwise we may read/write padding or
other fields.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 target/hexagon/cpu.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/target/hexagon/cpu.h b/target/hexagon/cpu.h
index 9ee138c007..cfe6541606 100644
--- a/target/hexagon/cpu.h
+++ b/target/hexagon/cpu.h
@@ -206,7 +206,7 @@ typedef struct CPUArchState {
     target_ulong last_pc_dumped;
     target_ulong stack_start;
 
-    uint8_t slot_cancelled;
+    uint32_t slot_cancelled;
 
 #ifndef CONFIG_USER_ONLY
     /* Some system registers are per thread and some are global. */
-- 
2.52.0


