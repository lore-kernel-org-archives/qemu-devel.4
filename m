Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FD8606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GfAF1ZLw;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XU7vGPyB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPzS-0007kd-3e; Wed, 23 Dec 2026 12:19:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgPzH-0007jl-IV
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:18:54 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgPzD-0002TA-UW
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:18:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798046326;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
 bh=jPzj6V5w5Y40UninPwvY0eqQjm/Jdwsv6iS4NaWPiQA=;
 b=GfAF1ZLwWUTdSIlomZ6+7Pyo6VNk1joJlOowRjXNOslU+nj6ewcDxHHL5GL114K1xW5myP
 6rMnIz6TnvjovO4IW2Q1wS9YR/BeyxIQp2Njn+M+TMs8587/imt55DoaSPal3HwtmKXzp2
 2P+i4O7qD8DC8Ov9cGdj/xCMKFImGAE=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-434-_DnNvL1_MsK4_yey1m9p3Q-1; Wed, 23 Dec 2026 17:18:44 +0000
X-MC-Unique: _DnNvL1_MsK4_yey1m9p3Q-1
X-Mimecast-MFC-AGG-ID: _DnNvL1_MsK4_yey1m9p3Q_1798046323
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4eff4ea28e3so1333228f8f.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798046323; x=1798651123; darn=nongnu.org;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jPzj6V5w5Y40UninPwvY0eqQjm/Jdwsv6iS4NaWPiQA=;
 b=XU7vGPyBv0Q+3pv8XNnygblsfeVGOsd/JtM/nXrcmjPL1aUl2aeN4MtbstQVy0+MIX
 xNnfA9OKYN1WjeNrmwHqNTsrq29chS9J1WXDwiJkEuvb+vX6NeyHFM5tZPpDFs8IBODe
 fA+8EuGng6kcsWHNeQU6TmhVBINxqeR7EbysILxASzAomNks5CVk1NhjnL1Q9EglgTnr
 ZYum8BJREYENC/IiSACh0seBkaq8Ux00mxU3HxR9XeE2QlzD3oe60I2t4IxskhTvHdZN
 8vBCHt84m5Qd54vIPQbBOAgYNaDzq5LTX57hcqb/oCRSCd1Kxjj8rAWzy5FdamRz+9yn
 w60A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798046323; x=1798651123;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jPzj6V5w5Y40UninPwvY0eqQjm/Jdwsv6iS4NaWPiQA=;
 b=lNJmbXNofC9PrfipvHjre7Of0Wn0e1gu/M0xpp+uJGqcwleiU3odOJw6tVNsTDXRV2
 O+pctMPK2nzTOH37pRXskLHuU8c6GVwOSAuBGAXWVqzMWKhOVLV5xD+4UJLAX2K/iN66
 YQO720JGtqdEkqY5PkLMznV9R5v+FzxvgY3fMP9ppo2CL227FecGG4A3lv5nREfbYH9v
 Qi1s5IRVWrS626Ot346arrAECs6B7Yys+rSUM65bW07nlgf127EBSZumRGejGLKbsIGh
 IEAykrKbQ3byq4mzQ2VyINRC2LmdxmbBeFoC+T6LIR+0M7kck4iaVoRKQpUg6UONlFxi
 KbJA==
X-Gm-Message-State: AB4q+uG9/zILl+a4Il3ThZIkg/mmKr/nT2JBk60ybtgIFqumNjTXUfBl
 aYFvt77UdxYmKpU4MDrCpeMCyTlBSytH1Jxx4QToQ9kgdvW/XC1IJW96j5sltH+GVUasTuOkb+x
 SBiIFjcJobCHgxfmdk+fL+HfopaUTWg54rmcChk1yqexNXFv+2B66/ClgQbcpeGWjwpjybhNgPR
 bkaonzl3rMa32h4aC9TuFd9PAVNaqE3a+iSw==
X-Gm-Gg: AZFdTZdoUGpDBYWMJoUKwv56HrPNr62z987uoxzjcOoUxyKZ4cLCjs/+f4I8go/34Gp
 2TiGp0Ig+CxAf1bwaDhClIwhsxkwjWMXqLvWxu4kA/ghIyB7/sipKOcrUptoOxSaGLzJa5tyG+I
 b/tPk1jprh4K/fX8qKIhjRmYq7ltM5yF7m6NP0vrkKOlpbJbpb98t2XsvbdlULgjqW0+4XqKR8a
 12xuJ1oMgBuSGLWM0BTzQJvRo+GmBPMVscwMfyVHOBJ07XxB9ecsQty1W+u4mO0EwzZXHlmFykK
 0vA7OBSR4hk+pnJODgFln93TIgsZH3+0y+B7PBvd1hfdklrhS0ucTjM6SfvwcrEIeRcbApET5j5
 5etz2HSVSyn1thwBNxxXg2nCTgi7FhkAhiUsL+D1i9N7rrLToP2lzjA==
X-Received: by 2002:a05:600d:2:b0:4a3:59c9:a754 with SMTP id
 5b1f17b1804b1-4bdcf8b1a52mr86193405e9.22.1798046323084; 
 Wed, 23 Dec 2026 09:18:43 -0800 (PST)
X-Received: by 2002:a05:600d:2:b0:4a3:59c9:a754 with SMTP id
 5b1f17b1804b1-4bdcf8b1a52mr86192795e9.22.1798046322272; 
 Wed, 23 Dec 2026 09:18:42 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb7f9889fsm259213805e9.1.2026.12.23.09.18.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 09:18:41 -0800 (PST)
Date: Wed, 23 Dec 2026 12:18:40 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: qemu-devel@nongnu.org
Cc: Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-ppc@nongnu.org
Subject: [PATCH] spapr: nested: restore SPURR, not PURR, on nested load
Message-ID: <2b5bcebaa21183197c1a28e6d89b946abc421996.1798046118.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There's an obvious copy and pase typo in nested_load_state: it stores
the saved purr value into SPURR instead of the saved spurr value.

This was observed by the kvm-unit-tests sprs test, which
writes distinct PURR and SPURR values before entering a nested guest and
asserts each is preserved across the world switch: SPURR comes back
holding PURR's value.

To fix, load SPURR from the saved spurr field.  Now both registers
are preserved independently across nested entry and exit.

Fixes: bb23bccebc7f ("spapr: nested: Extend nested_ppc_state for nested PAPR API")
Cc: Harsh Prateek Bora <harshpb@linux.ibm.com>
AI-used-for: debug, code
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
---
 hw/ppc/spapr_nested.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/ppc/spapr_nested.c b/hw/ppc/spapr_nested.c
index 10cf634da19..60688d703d4 100644
--- a/hw/ppc/spapr_nested.c
+++ b/hw/ppc/spapr_nested.c
@@ -268,7 +268,7 @@ static void nested_load_state(PowerPCCPU *cpu, struct nested_ppc_state *load)
         env->spr[SPR_DAWRX0] = load->dawrx0;
         env->spr[SPR_CIABR] = load->ciabr;
         env->spr[SPR_PURR] = load->purr;
-        env->spr[SPR_SPURR] = load->purr;
+        env->spr[SPR_SPURR] = load->spurr;
         env->spr[SPR_IC] = load->ic;
         env->spr[SPR_VTB] = load->vtb;
         env->spr[SPR_HDAR] = load->hdar;
-- 
MST

