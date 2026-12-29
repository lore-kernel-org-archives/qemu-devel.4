Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F21606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 06:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=me.com header.i=@me.com header.a=rsa-sha256 header.s=1a1hai header.b=BKISDXCi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiR5o-00048I-Fq; Tue, 29 Dec 2026 01:53:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mhjacobson@me.com>) id 1xiR5g-00047m-B7
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 01:53:49 -0500
Received: from st-2002k-snip6-5.eps.apple.com ([2a01:b747:3001:205::6a]
 helo=outbound.st.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mhjacobson@me.com>) id 1xiR5b-0006MV-Ol
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 01:53:47 -0500
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-east-1a-100-percent-5 (Postfix) with ESMTPS id
 411711800189; Tue, 29 Dec 2026 06:53:27 +0000 (UTC)
X-ICL-RepId: 01a2c093-4abf-7f5f-b04d-f5ed32139810
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=me.com; s=1a1hai;
 t=1798527211; x=1830063211; bh=JHGfuMSQ1rR1ZTwtIs6StoYnNJ/RNiRtWu0bPJ+pXs4=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=BKISDXCiLTJ8wCLG337QrWWznFDBpCVXPXvZztvgHv50pH5r3NErvdFvmoUiA+a/Be/VFdd5+2saZK1CVXP4f2IgFfC8jXXnPskHimI5pyrOSyOGCIk5tV8tq6dSJ1e06R7j8sX13qN3k+aLe4r7mjLm/Q+SnRfM0VXBH0REfPBIxmddMCria2PBIlobad1EiqMPXcTWbYBfFJTtTvzFH0eX65kMaEtiWn4ZAp0cqW24yvwr+wbyWMkxtSgo5WbZh/spOgTD7fD9UanmXqUMIFP+2YiwTaHwDPypQI69F3wZ58OR/T153ddOZLPoRe3XSEYsw0sdkAGeE51kDhZu2A==
Received: from smtpclient.apple (unknown [17.156.216.30])
 by p00-icloudmta-asmtp-us-east-1a-100-percent-5 (Postfix) with ESMTPSA id
 E7E341800182; Tue, 29 Dec 2026 06:53:26 +0000 (UTC)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3696.120.41.1.10\))
Subject: Re: [PATCH v4 2/3] target/i386/tcg: fix EIP truncation for wrapping
 near branches
From: Matt Jacobson <mhjacobson@me.com>
In-Reply-To: <75479248-0e8d-4198-b9e5-231df9816f1a@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 01:53:24 -0500
Cc: qemu-devel@nongnu.org, paul@galbraiths.ca, pbonzini@redhat.com,
 qemu-stable@nongnu.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <42C99D20-D71C-48A5-BA53-CBFE67226368@me.com>
References: <20260926235620.851099-1-richard.henderson@linaro.org>
 <20260926235620.851099-3-richard.henderson@linaro.org>
 <6080974b-f174-4e95-8846-26ed13202dcd@oss.qualcomm.com>
 <9c44d872-586c-41d3-906e-1a35aefa0bf5@linaro.org>
 <75479248-0e8d-4198-b9e5-231df9816f1a@oss.qualcomm.com>
To: =?utf-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Richard Henderson <richard.henderson@linaro.org>
X-Mailer: Apple Mail (2.3696.120.41.1.10)
X-Proofpoint-ORIG-GUID: lu53IgXgfULmg7epf7oSplKjIV79vmPq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyNyBTYWx0ZWRfX1dDqmchhOWJ7
 EjuPe4f+Dzr34Sx1fbvCDiUaHw2J8Ev5InRF93vR0U+Sg3FXsfBrxnd6ttWg57Fyq+tgzQehRVH
 cwa3I6vzgc3HIaElWLsdTTRnw/pUABQouYXbxcqwrP56bFOq4Q8kVR/htr+WLYUtP16Eb9Zfp/g
 vSWBztMUoGKgOgt3K/pQa9DHfM+HWjyj9pM7k5IJ9EjBBcYo7XGOlF4d7CJDSquUuJiwP5oYkoZ
 2xHat3nZwY98JJ3x4xn3U0lQ+8Bg3yR709+p3bnoycHJX7FdrBok0Vn428leuEbtZ0fPZGr1AIO
 5vj0Fp4CBA0gx/PNQKNpnosYemVQaLonNIEDCAjACBpnni0ZDflOLrbwL4JJ+U=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyNyBTYWx0ZWRfXzA5gOvb2T1UD
 QfN7LlxjJ6Q4nadpIXawyJaMCKZpuBJyfMYfeU14+Rowy7Hhhis7kbAMSeWLP+PFXlumyfGsF77
 IrxDd/kncBGVXG16mJxclGSOpzLRkjE=
X-Proofpoint-GUID: lu53IgXgfULmg7epf7oSplKjIV79vmPq
X-Authority-Info-Out: v=2.4 cv=XeYcX455 c=1 sm=1 tr=0 ts=6b3358e9
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=Z7GCepxVSdIA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Lz8lNifEoAKVmCoaIBl5:22 a=50o8XvzfaAj-AnhJYp_H:22 a=EUspDBNiAAAA:8
 a=5cE0Prr6vsWKGxh6VBAA:9 a=QEXdDO2ut3YA:10
X-JNJ: AAAAAAAB7mq5+48rWJtjWO7TQIkiMZ6nG7B73hdizk3F4Av9xEi3TWiP87XghphwmHUm8H
 ZJ3K5Eij4RzdAW1V1pbGcTcdjoq5RQg5T8AJi6Wm89AwhNU97LTfmUtRxNe5JADGwSknOI
 6oxtC5WOtmQPxv0WjatiWmNlm7P6dZ/fOsgD6oALc2H23G6HTZgqg/Ckm2c1K/XFHsuXJR
 vmPiyN3MMZpgjFEuoQNr7IW3Uievj5FsoYnDR9kUyh8WGAbl11u58kgt1FA8Bt67B8X6k5
 iQtJJ4ItP+asBBTe9Ng2uMnNd40nLLUSPaKK5XcIriGD7tHo4lc75wfLUOB8a5TWDEQSm+
 6sKaNxL0Tb6Wr0t0pir4/Q4xema5pHHjDCO3WS8Ur1JugkVk8kRIpQ3iTCeAP/3sF6gOsD
 xCItSLkhmLq6utkefMU4HUgrF7AA5hUeMaGV2GLFZJg4HY7AxoF+jqgEHmy4y6kdr20UyQ
 ALRkucV4L7UGjh6hs6xvoKgOkNDQRxpDAZfbJB9INdmW2RXd6ez3ekhPreHOKSm7wHAU1f
 aYkHfF/BxcshlD8GUfNQOMuVFBN7BCef7BPx+6lrddjj3rJzSuPAiIsywH0c3Fvzrd2pLb
 UoUZpVuuTvHAmsXnf0rSaxH74zW5cGRxskM3NSjpwxfQUNolFqGXvtPhTT+Oa5kOJwefZy
 jT46FzMjeKts/UfnaWEkHokxeXkfjSVO7uCN6il71AE0GX0tKzzP0GGU2MQEeNaxzoYKjF
 NBr0UWFdDSB12di5A4VrsvbHl+IZfs3MmoXz7jbSxayxEI5408TGJEHKybkYd+L1fEY5li
 KlbAxKWYGwpDC7MEjOLBz8mO7UOILFZqQaACFimEUpj4sYp+8Qeio5gZiquafeQ2vvRKHV
 5xKZWpQyKnjdwRmMgiJQqEztLrpc70gglKvMJdZGVWwXI2EJa92JhJTrBCJxZqOdVaz2IX
 KUpmHnMMvRXykAYcoHQ4ytxO83huDOpKwDhDMM+G3qL6WxUS33B4ysupnnp6O7rAhPLqf2
 O2ODcWYumuY915PecxfVYob6fD718A3qsc4uelxFdlW3wbUvwdd87hChRfUP4ZEkbbZxFS
 6SJnufNYoRijEDMNBlqmo4IczctahSnZlo5PeshdjMCk+ASGa0Fls+WRyEc2UODBPbimVp
 hW7BQ69AKZFlJMK/ZuM98jv67MV0HGeoUzpJPlBn43zBTgGJGP29rbxBCgX6dXvejgw4+N
 8w+TLVkGLy9+spwdPmDNzH0QCk4uvbwVmtumFGuYMcbGZ9QwCdKsqWSR2qQR19BJfnvgnO
 wB0nfcg06HX8p1lqzgG7UEXC1vsHO+WSeejYlbiEzA+XteFlBwunmtc0ikWCcSnftIf/th
 6c9Huk/8RfuLPoZo9NT4WJYoEcV3MUozsDXlyME/
Received-SPF: pass client-ip=2a01:b747:3001:205::6a;
 envelope-from=mhjacobson@me.com; helo=outbound.st.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Sorry for butting into this thread late, but I encountered a real-world=20=

example of the original not-wrapping-EIP bug, so I figured I'd try to=20
help out.

> On Oct 21, 2026, at 12:29 PM, Philippe Mathieu-Daud=C3=A9 =
<philmd@oss.qualcomm.com> wrote:
>=20
> and it found a way updating test-branch-wrap16.S to use paging aliases
> (see below).

I agree that Philippe's test case does demonstrate a problem with the=20
v4 fix.

IIUC, a CF_PCREL translation must remain functionally correct for=20
different PC (and EIP).  Therefore, generating such a translation=20
mustn't use the specific value of EIP as an input.
=20
This patch breaks that rule when (mask !=3D -1), by using old_eip (i.e.,=20=

s->pc_save - s->cs_base).

I *think* a simpler and more correct fix would be to emit the EIP mask=20=

instruction whenever (CF_PCREL && mask !=3D -1).

As for when to use tcg_gen_goto_tb(), perhaps the easiest fix would be=20=

not to whenever (CF_PCREL && mask =3D=3D 0xffff).  That's the situation=20=

where at-runtime (i.e., not at-translation-time) masking can affect=20
whether the target PC is on the same page as the source PC.  (32-bit=20
EIP wrapping cannot affect that, since linear addresses already wrap at=20=

32 bits anyway on i386.)

Here's a patch that does both of those things and works for me:

=3D=3D=3D

diff --git a/target/i386/tcg/translate.c b/target/i386/tcg/translate.c
index 2115c5c..05df9c5 100644
--- a/target/i386/tcg/translate.c
+++ b/target/i386/tcg/translate.c
@@ -2027,9 +2027,6 @@ static void gen_jmp_rel(DisasContext *s, MemOp ot, =
int diff, int tb_num)
     if (!CODE64(s)) {
         if (ot =3D=3D MO_16) {
             mask =3D 0xffff;
-            if (tb_cflags(s->base.tb) & CF_PCREL && CODE32(s)) {
-                use_goto_tb =3D false;
-            }
         } else {
             mask =3D 0xffffffff;
         }
@@ -2038,14 +2035,18 @@ static void gen_jmp_rel(DisasContext *s, MemOp =
ot, int diff, int tb_num)
=20
     if (tb_cflags(s->base.tb) & CF_PCREL) {
         tcg_gen_addi_tl(cpu_eip, cpu_eip, new_pc - s->pc_save);
-        /*
-         * If we can prove the branch does not leave the page and we =
have
-         * no extra masking to apply (data16 branch in code32, see =
above),
-         * then we have also proven that the addition does not wrap.
-         */
-        if (!use_goto_tb || !translator_is_same_page(&s->base, new_pc)) =
{
+        if (mask !=3D -1) {
             tcg_gen_andi_tl(cpu_eip, cpu_eip, mask);
-            use_goto_tb =3D false;
+
+            /*
+             * Truncating EIP to 16 bits can change the answer to
+             * translator_use_goto_tb() if this TB is reused at a
+             * different address; therefore, we mustn't use goto_tb
+             * here.
+             */
+            if (mask =3D=3D 0xffff) {
+                use_goto_tb =3D false;
+            }
         }
     } else if (!CODE64(s)) {
         new_pc =3D (uint32_t)(new_eip + s->cs_base);

=3D=3D=3D

Matt=

