Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FC0606A688
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 17:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=VWMH3oAZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjK7j-00020C-3z; Thu, 31 Dec 2026 12:39:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjK7g-0001zy-0X
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 12:39:32 -0500
Received: from out203-205-221-209.mail.qq.com ([203.205.221.209])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjK7Z-0002DG-4P
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 12:39:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798738754;
 bh=a9uzmeepY5jyBrX9AmlxeBjOuMP4PbMYlybpG8qYcfw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=VWMH3oAZGV+UNhqdCXf32SYrBSQWPk8OUhjwUXTYNp++qWjLdEx8lJcfR/qAvhQNd
 PnfpbG6b89qdh3X3Nvd1l+lgOidd/4S18rAn5MC/Sder08/MuCR7n5BvBsOEHkOK7e
 UCDlNwkkwl1SR3fDTw8oh4TkMf2iDaGhZ4Cyh1Jw=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
 id 9CB04417; Fri, 01 Jan 2027 01:39:11 +0800
X-QQ-mid: xmsmtpt1798738751tjo8xng3j
Message-ID: <tencent_AF794390E8FC95E6B6F76A554B53B9E3C505@qq.com>
X-QQ-XMAILINFO: OQac6g2KrvnW3UQwBDsrT5tG4rD1RgJ+E+M2QvO+fXPsLCBVWxsEDJoBasI8Qa
 jHOV1WqTUJUnROdKd0hpeQYPo6ZKjX1i/ROUPDpX9ofIPWikMAOVNsj97AuWhKq2yHMBUJe8aX0N
 EksVi4Cw0BirV1EPPGMut4hVH/xOSauGl+FBOK+CA+BvZ75z7/Tfp2igoG3dbJNr2JySVyDtGJRb
 BCzRYzuD66Ru0ut9JfQm4AJRyIIerUd7qr+e7zrIr7h1/dZvESP5f4u/0ZzlcIMrlDXXjD3kwIw5
 p0t0DSbqllIvJj0ipZMH0EQSZSP0HDmUPX/nEgs9fa7PDpwLMu/oghj9QkIKhMHtQyUiNVeIniIF
 XTiNCZdHlQlxksJ96nktCuoLFp0SpaVuuw4xpVjL1Zgc8V+I3YwSPfPRMBE1Up12O3jk+KKNX2HW
 LNnlVeTGtL63VCRwBs8bxlVUXiV/aGM4YLVAjK7IEq0NgOVuHnhd3H+GVRqdqixCvzLwLiywc6lb
 XmQkNpGEA9h6ODkVQ1BnSZFJXMhBwnoeRM3mfwI1OobOE0ZKMig06rGktyETMpaD1WvYBxGwYf2P
 uqZsfy9O0ntCaoOxfdBomB6eilifo+FqZ6czb3gnMowT6j/KGar+6cqpO237jFfap/+iq+dcLPSb
 JJEeU4ke6CruZxS/t5yD7bAYoi3ZN/14VEBJZLXXigaAKsfnljZTc7yoSlLuTLXuJ/sWROErkhgA
 sseQJotbHJ0YOdelYdLG4+PKsX4wrrYovCLAAKf4AfALBBPcd+ZCWJgHEzGxEvkyZX+LOgihj01n
 4nBgRTYv25AIJpU/vyDmLBVFwIR/TEHcKjhx21vUuY+TCeIGpUNa5kgAUxE5vRhLUJYybj4f+vrE
 M2rU+QNsNiTsQ41ajljKI5XrZM8wKUbla/n4krRIO3AnzRLVDA6ESiO5rSI+x+kmclSOuMudCwbD
 EoxOLlerMvTq5yzg28sndlsIgdnWahuIwk5n9CjMHolrN4D7bUW4JT5WCUPc4luJ6TmkOSMt8ycG
 fqYThDTZinpmToKTvBuVoUXcxE0s+/7vqQHYNTCP7uNZB7cSTxopFlQoG7P1oIOCpZ9ck4uhrbY6
 mX2OEJHhgEJLUe29I=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Quintin Kong <quintin.kong@foxmail.com>
To: richard.henderson@linaro.org
Cc: pbonzini@redhat.com,
	qemu-devel@nongnu.org
Subject: Re: [PATCH] accel/tcg: Always call cpu_exec_exit() in
 cpu_exec_step_atomic()
Date: Thu, 31 Dec 2026 12:39:10 -0500
X-OQ-MSGID: <20261231173910.213290-1-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <1eded850-a397-4c77-9d9e-280c309ec722@linaro.org>
References: <1eded850-a397-4c77-9d9e-280c309ec722@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=203.205.221.209;
 envelope-from=quintin.kong@foxmail.com; helo=out203-205-221-209.mail.qq.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HELO_STATIC_HOST=-0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/31/26 12:36, Richard Henderson wrote:
> Ideally, x86 should be cleaned up to not require this writeback.
> This should be fairly trivial -- use the proper accessors for eflags
> rather than assume env->eflags is up-to-date.
[...]
> Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

Hi Richard,

Thank you for your review. I agree that the clean-up is a better and more
general solution.

I also found a setcc issue related to saving and restoring the flags:
https://lists.gnu.org/archive/html/qemu-devel/2026-12/msg05625.html

I think issues like this may still exist after the clean-up, because there
CC_SRC and CC_OP are updated inconsistently when a fault happens. Could you
take a look when you have time?

Thanks,
Quintin


