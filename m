Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8F4606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 05:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=GBTsol1K
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjrDU-0006BT-28; Fri, 01 Jan 2027 23:59:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjrDN-0006BE-Fe
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 23:59:37 -0500
Received: from out162-62-57-49.mail.qq.com ([162.62.57.49])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjrDI-00015J-4Z
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 23:59:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798865955;
 bh=jRJYHOhVJCCh3QnXWDODewGOp+sct3kdnYYIItn3RTg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=GBTsol1KCA/ZsNHTyAHpY9SmqusXPRFuq8mjppwRCDt9Dy2WSFa8tKI0XDqtYimlR
 qd0eiTqrN05GdvjBLUBwAusSbPew94OnK1B8jux+UJLmC6QSZJa4Y1qQ6fPeQmL/wk
 OYR+rN4PLUSp9u0QdkTb0SubjglcqJK1uHj/0rws=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
 id EC91FEA8; Sat, 02 Jan 2027 12:59:09 +0800
X-QQ-mid: xmsmtpt1798865949tn8zx7li8
Message-ID: <tencent_B75D56E935D53AF69DCD051BCE4168EE7A09@qq.com>
X-QQ-XMAILINFO: M7W7QqjC7ykd7YjYsheM+DSAdJpO35j1iTVJmESsR0zvKAJ5EM+6Kla4EqVM1i
 jH/tU9+TCZ1+51cdb/uttYq+P7gPQ7j0vfHFgYrrttsiuEgLl3kBduT9jYhu7ES4aizyWqmSJ7mr
 bipVlhvlsmjsPWiFTKTrnvX5ciZyY/Mq+Eb8f5sHlYJQTJPoYWZbB2vdvOCKGszq3Lavn/iFw2oU
 yrqixDdY1/5YGLK059hei/xmAJTxxfwEazzh76qhH52mjzJB53Us/DdL9aM/MO0/u0LDUEuNV/cZ
 UXuLI8a7zocYTDczbvvD4MzzW9qEFP5vrjjYUkmPEvPMVjof3YJ7cKv1hPUyAuO5ktfscDI/zN4D
 NGXZexo78z3DxMb8V6dLkjj75VjmLAkk6xwuLWba1zDp5vPsJyC/M5XIykbSf4+90wYsQBtpuLcZ
 Kw+XkE6gmOD/npigI7ahN1FOu8vKfbzzWgVNHFbmyCwjqC80uqszTrnijsL7t3Yn+cjUYGI0yMi6
 /0U6/dQ46dIBaaol/b6UBGGl04psIeGya3BEBjY+SkOgf89PUPiDsfZdu8t83wpqlWNF3kUudjsY
 JSmE5iLX8n9xw2KVvEcuZ+WruUko0hmCG8cT8qxgV0PKtWjclXuDPsLqi5apX1tB6j2GzutH0G3C
 trXZwYgI1b+QayLzkS9U4CzB8X9V9OVURLEch5jDwvRB5CYWX/zYSI1eHFjCQmii9xa8EJYkW0b9
 w+eREviT28VUEbBU6ux77yas9K30sF2pH3omZk4f0Ju2oASvWlT2/wouhUSiq0fTbKYhxS858uWg
 ofJh5ict3UAMyFh8jyshZ0ilt2Z7x7weFdAdyiAwt2i/Skqdsoe8Wz5I/K+de8YWMGBcDzCN2vv8
 5wzsvGLqiRDuZHSAxjzlpn2Qf5YW/f2AA7/X0A/1PWSRnhfF7PYHO+j92dFTlZfTNImMSNy4nVZR
 5vuEZ1WKBMklIUNFFx3g4yLZIkGXJdHeDwMdNd0DbcqtWnCOMHXmaPidS3HmbgLQZcRKd0SCf70w
 XHM16PTNjtF4Rlm77A9L5PWPKe5RZEg4fK8AXf9g==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Quintin Kong <quintin.kong@foxmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: Richard Henderson <richard.henderson@linaro.org>,
	qemu-devel@nongnu.org
Subject: Re: [PATCH] target/i386: Preserve flags when SETcc,
 PUSHF or CFCMOVcc faults
Date: Fri,  1 Jan 2027 23:59:08 -0500
X-OQ-MSGID: <20270102045908.3425549-1-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101232656.2407416-1-pbonzini@redhat.com>
References: <20270101232656.2407416-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=162.62.57.49;
 envelope-from=quintin.kong@foxmail.com; helo=out162-62-57-49.mail.qq.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HELO_STATIC_HOST=-0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Paolo,

Thanks for looking at the patch.

I looked through the code that changes the flags early, and I found
another case: LAR and LSL, in system mode. They should change only ZF,
but if reading the descriptor causes a page fault, the other flags are
wrong in the fault handler and after the instruction restarts.

REPE CMPS and REPNE SCAS also change the flags before a fault, but a
comment in the code already accepts that.

I have a patch for LAR and LSL. Should I send it separately, or together
with this one?

Thanks,
Quintin


