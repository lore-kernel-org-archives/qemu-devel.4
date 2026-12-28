Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C19606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 15:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=gGeOKoGg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiCpP-0006Gi-2a; Mon, 28 Dec 2026 10:40:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xiCpL-0006Fw-9O
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 10:40:00 -0500
Received: from out162-62-57-87.mail.qq.com ([162.62.57.87])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xiCp8-0008M6-Rm
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 10:39:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798472374;
 bh=f8CPfROEvKSJLq/qKRFtF+kBES19yRYSq1m+gGG90Mw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=gGeOKoGgSwdWk+vaDxRaB2cbgowdSaHkYIb9Oi3En+BOOlothvc6tf5ZUDWEzknWo
 TeKBIY8Nl7QCyH7zFAK2bYg+4LYhGerXERAxzIGPoogxzlGhEQaDwwnSWiex3wyOhz
 LyQDu2jwklm76Qc6wcjkxbLUtn6NYaT+8jUFqZzw=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id 9DE1B295; Mon, 28 Dec 2026 23:39:30 +0800
X-QQ-mid: xmsmtpt1798472370tcm8chpmg
Message-ID: <tencent_9E9DCB0591CEDD69307BAF563334133B1009@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25G5uS8z1bqLsi4unAgPKHH21Hqfzyv8zygQUaJ/sMUWidsB0iiG3
 /Bbwa9PeKjD0U2j6w0/a74LZK+rmxWAg90RLuTKN+90nXtg6oRXsFWCHG1HMtF97F3cRbbYPehlC
 Tj8SPqcdRsklriZAmReOiJwxPLPaMw1K6IvyQmwWAT/gZTHgWudHIYKsx6bG/joRx27F4Np0Egk6
 ZhxLD2AkJ5bs72Zest2M7CMWGuW61YEH7/shiCiqOUlJk+vx/TCvRr3IvKuNjVWS2wj1iB+gWQmq
 H22gHMQzU8TLtfoZLZwaBmk9lHyMvwQEsoqLjuDMwcWtdM5SbVi/0xQTa6K4wS8eSacg+KOCoEeZ
 3vVSUelS106QgNKI/a/ha3zDPgQCr2NYaGFy479p9AHK9TmEt2vjzMA25xqp1jho8GObp7YV6mER
 isUMON1L1tAIDlQJ6snBG2w0vTSeqMadQyrOmXXx4EgRzi/PLMVCmmnu2ggMjE/vkxpeaMtV/MU7
 POabM6XDI64LqeHX11ho9D6plq6UPZ2XZvzWG3G44X9R5Qysk7tf6S1vwxG7Dvl3tNhmE8HfGP5M
 hgpGS1d5FwFP6VjbwcjmjuiQr6RP1R3bmHFX5iz9gl7i1+VLXRTRRmJmORuI40ASFSVL5CieJIxM
 MAN/3fPS5yPxT4zpY2KJKTQll3CzInEp34KwghIlHUOvUs0pHxn6jC7qHGEbssq9OFIWBTfZfIQk
 +f/Ktpv/eGhXvc5m63LWMa7eM38CocfPr6TcUA8QVBp+sqamw6kwt+sW3vIgNAzrDgZ7HxAOYnKC
 Umvg/hQlUGxByZeD4UkazBAjLEl2eJGOaq9fVny1bcQL7YRaFNh1ojUVFYW9Y5C2e0KPV20iRHTy
 GbJWZtknJZqMAsEd/D1BK7Pi97S4sawDekkfL14OQndu75YSA0nxOq2NCc6sga4RxB11wRT6/FhS
 Wa1FXYpZtZCPZqBhT2VrVAq98iVph8hhfAlajaXwF10P6Xiq/OkrGq/OLi6oUuecTnjZdmgqdGeI
 BJQpi7JmXK1kxf91AfhaHky+JcX+QdT94OjAIDvKRAfnEh0AFp
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Quintin Kong <quintin.kong@foxmail.com>
To: maobibo@loongson.cn
Cc: qemu-devel@nongnu.org, 17746591750@163.com, laurent@vivier.eu,
 deller@gmx.de
Subject: Re: [PATCH] linux-user/loongarch64: Deliver SIGSEGV for failed bounds
 checks
Date: Mon, 28 Dec 2026 10:39:29 -0500
X-OQ-MSGID: <20261228153929.2041061-1-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <4d70b54d-fb78-cb55-6f23-33c5295d0e54@loongson.cn>
References: <4d70b54d-fb78-cb55-6f23-33c5295d0e54@loongson.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=162.62.57.87;
 envelope-from=quintin.kong@foxmail.com; helo=out162-62-57-87.mail.qq.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HELO_STATIC_HOST=-0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001,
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/28 10:29, Bibo Mao wrote:
> I am ok with modification in linux-user/loongarch64/cpu_loop.c, only
> that with test case fails to run in mainline world on my physical
> hardware machines.

Hi Bibo,

Thank you for running this on real LoongArch machines. I have only run
my test on QEMU.

I think the reason may be a missing alignment check in QEMU. The test
uses address 2 for ldgt.d and ldle.d, which is not aligned. Could you
please confirm what happens on your physical machine: is the signal
SIGBUS?

If so, I will use an aligned address in the test case and send a v2.
It may also mean that there is a separate alignment check issue in QEMU.

Should I base v2 on your series "target/loongarch: Small enhancement
about exception"? With it, CSR_BADV is no longer set in user mode, so I
would use env->exception.badv in cpu_loop.c instead.

Regards,
Quintin


