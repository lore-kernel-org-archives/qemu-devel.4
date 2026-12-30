Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3E0606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 11:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aQB/gdw+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gd3OQZEy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiroE-0003ix-Jq; Wed, 30 Dec 2026 06:25:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiro6-0003iD-B8
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 06:25:26 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiro4-0007Wj-IQ
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 06:25:26 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU9lpR73867981
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 11:25:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 pksg+Eq+O2KXEpjn9D5oNtYU1rPDQk7S4u1nC4kdNJc=; b=aQB/gdw+DYC+Jf7o
 r0+VgpMZuSj7+tgjgvL0566dMjaaSP5YYMNLCHXIDYDmTKntNuYmEiUiO+cKSs4U
 rPADOYTJ0mkImo73jOTK2edThr+JEJ8keVIkiYs53BR5bQR116aw9DqwqJjidR+K
 2Xws/Jx2LQQHiz4WdUeOohtEyHEXBF1WO3BnoUoc/suI0/UdWcQg6GmVkLID8ELG
 TfGpiRTRIqj1KIUhoHF2D8kHXineOZAkFpJBYlg/Hf18MRxYOylo6U5MiBDGvsoN
 ioI2mlFHPZVhu65yNAL7n2skMV/lSngdtxgK+g30ge5YPDIU4pRlZFpklEfSPJ2y
 0gFHgw==
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com
 [209.85.161.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjp32h71-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 11:25:19 +0000 (GMT)
Received: by mail-oo1-f72.google.com with SMTP id
 006d021491bc7-7322a25c2e3so6639209eaf.3
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 03:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798629918; x=1799234718; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pksg+Eq+O2KXEpjn9D5oNtYU1rPDQk7S4u1nC4kdNJc=;
 b=Gd3OQZEyDupD1i/G+CT1GuPMdxRo7ozmb8UJ8CKBFH9LMjDXoJkXikEoibq2c8NOvb
 dvMi3LL+GHkgGiSolhf0ZvXOfLQf3D/FI4nOGg1QpmBYCRZux0fNOpcVu5mEapW7KSWh
 6nT3hxeMDRdLzaWAvUfLAEwzlR6ipQXIeDZcSejXKd2Xgf3n8734uWlanHPZp/ki7YqD
 ptG0BKYi+S7x4nS76QXyxpWV0b8MU2ADa19gkjxALZaCsajc4q/PilDx56k1hU366dAm
 sznYBvjaq1uRviF17q2YtfeJiLg9ZFxqkTap9xQuqYraPmHsz/+fgr81zzMXjtKYS6yZ
 sP5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798629918; x=1799234718;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pksg+Eq+O2KXEpjn9D5oNtYU1rPDQk7S4u1nC4kdNJc=;
 b=PgpHl6DALIvfgqX/caCpYkvwWofDyEpcL1dsK+X/i+YhKQXA4r54oUFEEDk0Gntrrl
 hDj1sjT1Orxcj6KSx7+BPhwGXFornmkE/hkEcoa9MkyjZEHSN1IEfS/hT0VXAQg0TQLU
 RzhBLmg4DiKjGc0/27ZaMYLf8HvTE5E1/dsiRh3FVEjl9t42u7aT7I0jE4l+PMEnrKIg
 my7sm7omZ1qFLRTx12XUsPHeMOKWmbc8ggVmOuFaJL8jvQf+2b6WuVmWvO+r28uvNzuQ
 HUcWuHgyKzT6S4VAHviLAFngLbCMxxdvh9lkV0k4rCjIlqF/yiHYX/V+k3W9hqz00s22
 wydg==
X-Forwarded-Encrypted: i=1;
 AL+hErFZWNaR4IZZoWhNnJcM2kqZBBlJymYpQB51iut3+CcHPN8fFfvYUcy1E0QPNmJrFBN2pLDFoanKWEkm@nongnu.org
X-Gm-Message-State: AB4q+uGxuucPWgwd0pOFEcDTpB2T6MwP1OVYh/WCZn5xrjjH5Gk4tfPV
 9bu23Rq53Tvr6ZMat7EW+tzIfbhgeO8CKpM9/3WfVM67PL0Qd7abOS8qGOtKD6B8+sJnce3gGYI
 UEzYwb5s5lnXpwZ+PnIS8ucbMF3F6RUl0cYkmW1N63/GTakKPfRYurjVien32oN6sRw==
X-Gm-Gg: AZFdTZdu63/2b9p4qlWVe7GjtN3FILAk93DT3N0RBeo3oMvWmxQTVIF3LoBhRyqSxS1
 HVtOsz+h6ysCQT/V1h0xWyJuZkVnRpH/bzZ5+X0wPOnFmoat5D7lsD/wDtXbvFIG1kgNX9oGLQR
 pKbbMep7eWDBBMyp8FxuanFu1MO0nrTPnnvREI1WTDhHq5VPW+hC58h2ZgE0VmQtzfxGDD0hWYM
 0Ec/qlfMA3DPrKekhKxTS7Qanj0Unu+g7UIusXZk/oZC3u73VhfEmIv7BEXSTYswsQsU8fhWIW1
 3EdCM0zEHn5QBkdbnOuay2pa612kFvBJiy1kIQoM5QGtKpTVTTZQvMi9CsNarekimTalu4JDeNp
 f/6CrrudH6FeV64Ai11jXIG9yrAVGQI9MHQfiYI4MBvjNqpLkDhOhg5uRiJjk094Cco7gNC0XAf
 m65LXWlwNjjrE511ipp6jW
X-Received: by 2002:a05:6820:55ca:10b0:6b1:a812:987b with SMTP id
 006d021491bc7-73ac49a2ec3mr13562485eaf.14.1798629918255; 
 Wed, 30 Dec 2026 03:25:18 -0800 (PST)
X-Received: by 2002:a05:622a:648:b0:560:2105:5006 with SMTP id
 d75a77b69052e-5622a081c09mr243273581cf.26.1798629480751; 
 Wed, 30 Dec 2026 03:18:00 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a68425csm263710951cf.25.2026.12.30.03.17.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 03:18:00 -0800 (PST)
Message-ID: <73956ee8-f27a-4c1b-b142-6786bab201aa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 08:17:57 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] target/riscv: Fix STCE enable check in
 write_henvcfgh()
To: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 qemu-stable@nongnu.org
References: <cover.1798585424.git.zhengxiuyuan3@gmail.com>
 <fd2064e8ae26faf1f6d575efef039b9b25c26cc5.1798585424.git.zhengxiuyuan3@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <fd2064e8ae26faf1f6d575efef039b9b25c26cc5.1798585424.git.zhengxiuyuan3@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0MyBTYWx0ZWRfX6U3UDOu7hXHZ
 +/PqDi5CPBHUgJlvmylHNRXIS4WbTBeozu3RcUJJPs/2BINpxWA1M2PY+koQomiHdWgdgKJdeOD
 N0qULJfhHlJIkMpmlXR/UDSYY1DHAtGm5rDUjJImJspdXSPb/kP/BXLN4vOD+fQ0VE6hN4amQoT
 uM/3shQXNIcMNaZqKZD9t0wVdW9MgbsRhgbqkAJgFQ5olr6NgyUoxbLdBjjPiGwyeNNgNA/G5Hq
 1jrQ8UqAn71Cmq3BKBWv2BNsYZd/YS337Eho/sSi45BmqVeOFSxvk432q6h2M120f38PAbEfYS0
 yH/n1jvTOgNLdp4A3gwT4f+uXAS+o+/AUB1ggntfpkPNu1TLRHFOrnXpNaRdpvg7mAkTA3+Xlji
 oK+l/SG3/XI15vxjAun32tw224NhKN3L3QRmB3khsOBfY48vKBiSR5SE38grEEGn7QfFrZ7L6AZ
 1liR1HEoO9+R01/jVKA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0MyBTYWx0ZWRfXxNHaBN5MoBMS
 /VRiWrAld3Wwy7LY308bjvqBpfNMJ+bWzyV4ZVf6+n0Rvt48JHvO3cRpDSXi2FxoAE5Yv+LBjdE
 pbAWoiEBq/0z5QeVnou9zGQn2+swnKs=
X-Proofpoint-ORIG-GUID: eHhLiq3QZBBZzb_s1RJ9YY8UGmQ1w_D_
X-Proofpoint-GUID: eHhLiq3QZBBZzb_s1RJ9YY8UGmQ1w_D_
X-Authority-Analysis: v=2.4 cv=PuQG/AM3 c=1 sm=1 tr=0 ts=6b34ea1f cx=c_pps
 a=wURt19dY5n+H4uQbQt9s7g==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=p0WdMEafAAAA:8 a=69wJf7TsAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=KkXazDl42-YoH4s1reMA:9 a=QEXdDO2ut3YA:10 a=-UhsvdU3ccFDOXFxFb4l:22
 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_02,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300043
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/29/2026 8:37 PM, Xiuyuan Zheng wrote:
> On RV32, henvcfg.STCE is accessed through bit 31 of henvcfgh,
> while HENVCFG_STCE represents bit 63 of the full register.
> 
> write_henvcfgh() correctly uses the shifted value valh to detect
> STCE changes, but uses the unshifted value val when notifying
> riscv_timer_stce_changed(). Consequently, the enable argument is
> always false, preventing the VS timer from being armed when STCE
> is set.
> 
> Use valh for the enable check, consistent with write_menvcfgh().
> 
> Fixes: dff5f515409f ("target/riscv: Enable/Disable S/VS-mode Timer when STCE bit is changed")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5146
> Cc: qemu-stable@nongnu.org
> AI-used-for: code
> Signed-off-by: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/csr.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index c6e63d6..fcb6e21 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -3789,7 +3789,7 @@ static RISCVException write_henvcfgh(CPURISCVState *env, int csrno,
>       }
>   
>       if (stce_changed) {
> -        riscv_timer_stce_changed(env, false, !!(val & HENVCFG_STCE));
> +        riscv_timer_stce_changed(env, false, !!(valh & HENVCFG_STCE));
>       }
>   
>       return RISCV_EXCP_NONE;


