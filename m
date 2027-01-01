Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00117606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WtzSrCTo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjjf9-0007qX-LD; Fri, 01 Jan 2027 15:55:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjf5-0007ot-56
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:44 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjf3-0004Si-D0
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798836940;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=LMxvxYEvtfHRcj5Yg9A0NSrQDLwOrS5Rwf6WeCfVPcg=;
 b=WtzSrCToFctVm8zDnQD3XihXfi4WTnM3IiqjKWXyoDilRko3V2uhIT2mnF2LNRXS8Hmn66
 Rfr6pU2eHRO9SF30q0jcH8gL0aNH6hcAMz6Uva7L3m/OTNU/eB7wdMSGKTbLlAfHLIn/c3
 9kkcTain8cROVb8WMhSjrCgtb0ScQiY=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-311-9D4IrvOiNh-8aC7LlbyWlw-1; Fri,
 1 Jan 2027 20:55:37 +0000
X-MC-Unique: 9D4IrvOiNh-8aC7LlbyWlw-1
X-Mimecast-MFC-AGG-ID: 9D4IrvOiNh-8aC7LlbyWlw_1798836936
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2B9E01956080; Fri,  1 Jan 2027 20:55:36 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 421EA1956088; Fri,  1 Jan 2027 20:55:35 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PULL 09/29] docs/devel: fix the escaping in the llm-usage docs
Date: Fri,  1 Jan 2027 21:54:53 +0100
Message-ID: <20270101205514.2322866-10-pbonzini@redhat.com>
In-Reply-To: <20270101205514.2322866-1-pbonzini@redhat.com>
References: <20270101205514.2322866-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alex Bennée <alex.bennee@linaro.org>

The bold sections don't properly escape :ref: and ``italic`` sections
so the rendering comes out weird. Fix this by terminating the bold
section before we need the other markup and then re-instating bold
afterwards.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
Link: https://lore.kernel.org/r/20261206110532.3769429-1-alex.bennee@linaro.org
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 docs/devel/llm-usage.rst | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/docs/devel/llm-usage.rst b/docs/devel/llm-usage.rst
index 06ff9958e4a..29a9cc52115 100644
--- a/docs/devel/llm-usage.rst
+++ b/docs/devel/llm-usage.rst
@@ -36,8 +36,8 @@ tools are as follows:
 - LLMs are allowed as a tool to write *better*, not *faster*.
 
 **For any kind of LLM usage, the expectation is that the human contributor
-shall be able to :ref:`understand and explain the changes <write_a_meaningful_commit_message>`,
-the design choices, and the rationale behind them.**
+shall be able to** :ref:`understand and explain the changes <write_a_meaningful_commit_message>`,
+**the design choices, and the rationale behind them.**
 
 .. note:: **Use of AI does not remove the need for authors to comply
           with all other requirements for contribution.**  In particular,
@@ -115,8 +115,8 @@ Commit messages for AI-assisted changes
 Whenever this policy requires disclosure of AI usage, contributing
 AI-assisted changes to QEMU requires you to certify that you followed
 the instructions in this document and in QEMU's ``AGENTS.md``.
-**To do so, include an ``AI-used-for:`` line before the
-:ref:`Signed-off-by <code-provenance>` line whenever the policy
+**To do so, include an** ``AI-used-for:`` **line before the**
+:ref:`Signed-off-by: <code-provenance>` **line whenever the policy
 requires disclosure.**
 
 By using ``AI-used-for``, a contributor identifies areas of the patch that
-- 
2.98.0



