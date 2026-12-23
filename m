Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137B4606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 23:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J2W4Y3qa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgVLk-00040B-Mf; Wed, 23 Dec 2026 18:02:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ewrogers@gmail.com>)
 id 1xgV6g-0002c6-Cc
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 17:46:50 -0500
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ewrogers@gmail.com>)
 id 1xgV6e-0008Le-UE
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 17:46:50 -0500
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-680956596cbso1806433d50.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 14:46:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798066007; x=1798670807; darn=nongnu.org;
 h=to:cc:date:message-id:subject:mime-version:content-type:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qy6NJMIDn9MMcBMkeDNIuLm8fDCkXxVrJUNskbynCno=;
 b=J2W4Y3qa1QE/q7/3DUPu+1q3Iw1k9VTgIulqU7UiPi8/rpyMRpiNAEcCwv9VeF+2eR
 GpaTx6jD0Iv/jUtMV6eCoA1fBF9JUFuTtDOJXAsE5T9F1Egj4VRWJG/VpoggmWZnRwJI
 H/Zco2RdBABNVc24tnTbJg4SRxLjeNZRqMpxSXo99RggrLq2pI28kN/umlsxWmjk/H9I
 2QTZBiqElBzji6AJT1saA0mYn6PMFx5+7uHO+lYkmHuT398d6CvU9eXX1lx7vViU7Oxi
 4UC/eUIKH1MTofVlUjiPIyu78c7DtUWOBZQRFg7jX85405QqLdUbiTAE3dbqDyq0A1F8
 d/rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798066007; x=1798670807;
 h=to:cc:date:message-id:subject:mime-version:content-type:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qy6NJMIDn9MMcBMkeDNIuLm8fDCkXxVrJUNskbynCno=;
 b=C+M5uX7GBjDITOjzXFoNJZq3Jdo/wjUA6tm4IX8fr3iKS+YPr/HJU08P7vwet15aN6
 dJCrzwV3NoxRHPwr1DN74UzqgDLM+TbsUnP2uQFIQC5yczxURJOWEzX8BtKiyXiSai13
 Btc5sDYZvVs9jtZIrcyBFfRIR5ZlO1tNHPnOY4+i4svqB18/3moX7PYLjx+RUPxzmuIH
 rTLpK1JM3kEMA14a4Mb5wq2NTNPYKK4hxgFVgnHboAo3x4sq6iBdGA3mjf59HoQP6Po9
 9lO/AFQyR342ziGjQqWNtQDjXrMs1BEB3wkZf8yVmKEukzd+WUCEebhUxNixRbvo3v2t
 9dUQ==
X-Gm-Message-State: AB4q+uH/6VjY0FZ7JGZwbNUIoCDtLERH8eX8yCzIF73/6NBRrZj/pq75
 mX7TwSuIiS3UCdx42qn7uOsTVPQLIku5gIWO2sIjJN7JBMgwT9D2pNSLT02HsMXDbIo=
X-Gm-Gg: AZFdTZeztKosDmm3VXEB3qywil0YcnHF+AbUwF0TDYOnjHrSh/KJhfC3hHkX9rMzWHe
 LGnmlsNo92c1Ee94P3fQEl4NlUrg1QboiqbRHFghDPHpUE4W0sTRXhDErwkG0RvwVomsWjLSLO8
 1QLFZ3JNspWQT4IPXnu2kXicbdL/JweiJ/lh14WtvRmWWRhXH3eRnBNULcu1D8Gnpo0oGNfmZNz
 YHveLTQbsF27w3AeZ289e5czKqkEfUmnSQQvojhIMMu03Xq/4Kx5dKPi3yHk160FMgW9AnG8z2S
 yDOo34zunhHbpCWp+jdDazK0tY8F5KI95O5z8Lbz5VxIhSrnUrn9Z9fS6fRJMrvzdXPeh0Y0oAW
 zKodk4oYtJndvK5YDuYUfvSvPZwP/Jjavpf+JUFs5Rm4apayfRrdff0jsp2dn7Uu5Jb2O7xGvg7
 RqSNdzAiLNu30kl6I3Mx4cDB5TaS8oPRc/gL/l+miqsMYtF57yaeK2//Up8HGO71acUVCKdiDGT
 ukA5g0nm6IDKYsS5u44LQ93+76GWOd3lpw1oEuMfDJe1FkX7wuQUbdoVEABNEmNoSbUDRioaADS
 Lkjo3JdwK1b0SyW6jMwRerNpIe3AyuYtQ+Qp8wF7ijsg+wtuWBGFTG4cPJcnL4JLcnO/HA==
X-Received: by 2002:a05:690e:1349:b0:679:9e0b:dc48 with SMTP id
 956f58d0204a3-6820ebbc89cmr3015280d50.102.1798066006823; 
 Wed, 23 Dec 2026 14:46:46 -0800 (PST)
Received: from smtpclient.apple ([207.144.234.39])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b903e13000sm45986887b3.43.2026.12.23.14.46.44
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 23 Dec 2026 14:46:46 -0800 (PST)
From: Erik Rogers <ewrogers@gmail.com>
Content-Type: multipart/mixed;
 boundary="Apple-Mail=_FE24F8C7-27D9-497D-8DB4-807FC20432AB"
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: [PATCH] linux-user/i386: Fix incorrect vDSO signal trampoline unwind
 metadata
Message-Id: <25EC8EF4-B02A-470E-B574-8A6CA03C0531@gmail.com>
Date: Wed, 23 Dec 2026 17:46:34 -0500
Cc: laurent@vivier.eu,
 deller@gmx.de,
 pierrick.bouvier@oss.qualcomm.com
To: qemu-devel@nongnu.org
X-Mailer: Apple Mail (2.3901.300.60.1.1)
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12f;
 envelope-from=ewrogers@gmail.com; helo=mail-yx1-xb12f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 23 Dec 2026 18:02:23 -0500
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--Apple-Mail=_FE24F8C7-27D9-497D-8DB4-807FC20432AB
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=us-ascii

I discovered this bug working on my own Debian-based OS, implementing =
x86 Windows application compatibility on ARM64. The bug is a =
reproducible nested exception when closing PuTTY through Wine.

For full disclosure, I did have AI agent assistance in identifying and =
locating the issue and coming up with the two-line fix. I wanted to =
contribute this upstream for others.

My understanding of the bug is the i386 vDSO signal trampoline has =
incorrect unwind metadata. The return instruction has already consumed =
four bytes from the stack and both signal frame definitions retain an =
unnecessary +4. This causes the unwinder to recover the wrong =
instruction address.

I tested this under the latest upstream QEMU 11.2.50 (commit =
096b0687e608). When I apply the patch, the issue is resolved. This is =
reproducible without Wine, it just so happens to be where I encountered =
it.

This is my first QEMU contribution. I have attached the patch, and I am =
happy to receive feedback or provide additional testing if needed.

Fixes: a1367443bac7 ("linux-user/i386: Add vdso")
AI-used-for: code
Signed-off-by: Erik Rogers <ewrogers@gmail.com>


--Apple-Mail=_FE24F8C7-27D9-497D-8DB4-807FC20432AB
Content-Disposition: attachment;
	filename=i386-cfi.patch
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name="i386-cfi.patch"
Content-Transfer-Encoding: 7bit

diff --git a/linux-user/i386/vdso.S b/linux-user/i386/vdso.S
index 8df77b5..d71d8d0 100644
--- a/linux-user/i386/vdso.S
+++ b/linux-user/i386/vdso.S
@@ -91,7 +91,7 @@ vdso_syscall3 __vdso_getcpu, __NR_gettimeofday
  * DW_CFA_expression form that the kernel uses, and is equally correct.
  */
 
-	.cfi_def_cfa	%esp, SIGFRAME_SIGCONTEXT_eip + 4
+	.cfi_def_cfa	%esp, SIGFRAME_SIGCONTEXT_eip
 
 	.cfi_offset	%eip, -4
 			/* err, -8 */
@@ -122,7 +122,7 @@ __kernel_sigreturn:
 	int	$0x80
 endf	__kernel_sigreturn
 
-	.cfi_def_cfa_offset RT_SIGFRAME_SIGCONTEXT_eip + 4
+	.cfi_def_cfa_offset RT_SIGFRAME_SIGCONTEXT_eip
 	nop
 
 __kernel_rt_sigreturn:
diff --git a/linux-user/i386/vdso.so b/linux-user/i386/vdso.so
index e01c3818d0d2e4871cf39b2ddd21043d0695d07e..4876cd261601d9de3289b324443b5ad734c3e93b 100755
GIT binary patch
delta 59
zcmV-B0L1_373dX^<P<RZhS1I%T&UVW_=Vk)(r>;g%TTfSFa!ZWlPLuz1UyF$+_O^!
RumJ{YYfElISF;HR-veKR89V?0

delta 59
zcmV-B0L1_373dX^<P@q#N$i1*6Gw^@S$5a+Nc9>q*fg>DFa!ZalPLuz1VBd);ImT&
RumJ{EWoA}OF|!E=-vjvR7PbHY


--Apple-Mail=_FE24F8C7-27D9-497D-8DB4-807FC20432AB--

