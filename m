Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F10606A686
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 13:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUmWZ0uS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EUHd15NP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiAXD-0006yE-G1; Mon, 28 Dec 2026 08:13:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiAX7-0006wd-QR
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 08:13:03 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiAX4-00047Z-CV
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 08:13:00 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BSBpBNS3771073
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 13:12:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ADs/Gakw4PDgWDKfWtKrUdUW2Lj8g/a1yK08WyWxfzM=; b=DUmWZ0uS56dzxoG2
 UwpOgwfw7wQmR5UgpMxlYhTuxob5tbofgMXLVA8z1gW8IjoUAM6AyijGkUFfJCJx
 jjhe/EEhWuRQrMGV9FeuneuURNZ81shQdZ0IbXG/eZ2Owdv9svFsKr9CO3P6xo/n
 fAvUgJ5bj5TGMia3AcrYSg2guecLTIVYz6VfzZrq7s2UmLcya429zv1Affgk8G1S
 I6MRfZOUHfP0eVhLHcAG3CKaCMuDvhzTSOyMtKYwlNFK33vtTnbMmZ2uiU4CKNY6
 CcUzs0glNyNXSZ7+lbIrKVmhn81LAaRNgv3DxlMIwwBTpDmcImurTHpteEIG8N4e
 1Wb7jw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrnds5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 13:12:55 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-5608ec6bd0eso68595751cf.3
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 05:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798463575; x=1799068375; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ADs/Gakw4PDgWDKfWtKrUdUW2Lj8g/a1yK08WyWxfzM=;
 b=EUHd15NP/4lvBKXT7DnSHqVfl1CuWaszmNtdWhb7PxnsRu+yo45mCvyew5O8H7YwKM
 RWwDlvheJ45Y5IfpiqJgMkdGLTRQCdOqv3ZBIaPx3x7/9cX3WuzpyiQOoddMlSoY0Ktj
 NAJXDh4Y09cJXSxiiMkm8BLcKwU9AP2ClqmjKnR2WkDUM3pRI9PWh8usZWEB5tBldvh4
 u3D8zN3OJxtaNqfdrDVSnPYa7mgvykRUlP+qJ7nEQifzEiLxLPcaL8fL6eQzeFSp4cpQ
 VwyypBgQYv8VeDlNQq5x4MaJPoXtkajcysWnkVNPkTDD10pjmlDXZ1odkqc+sssv/gMj
 pEyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798463575; x=1799068375;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ADs/Gakw4PDgWDKfWtKrUdUW2Lj8g/a1yK08WyWxfzM=;
 b=dOd9QcIehCJNjzbEQN+SPzRiiqYee+OnwgfftuYX95l6btagDNTlrXiGULxM+Ly4Kt
 7IKUzdit3+gc9S+sErBPc3BYBvUmMYXqxWlKCdBLs6tiLnl+kBznVfXdjRU7gaMZep2g
 KyPQbjBzucR9iGIdRZLthQrDbHCrUPWlpoQuN2JvkLy2EJR4V5J8NVpOsh7LYOqr9X5B
 attN1Bab6nTnECaC7T5MsIREDPLkC9Js31/YaPTk2QbbWMNqNPvn9aihHn2JebHbzwf+
 EXOHtJFDkGHcIJ2Lz0BzGac5XpEg0Kj4LtzZYe+/Dnf+LCWyotDyyPXrhollKOYDGlOF
 7QNw==
X-Forwarded-Encrypted: i=1;
 AL+hErHZt4S+D6ox2/uRU2AL3kDrdgAiDq10yi2oEowm95BgtLqrZAKR3hE2WclHWna4UMSe+Ce6eAK+SQhC@nongnu.org
X-Gm-Message-State: AB4q+uHXx4xMo39iS6RwfhbbiZKoLumN09eihK8Y+ID9hp44j/IOYlmy
 aRPmHux7wsqzVW2zTOPjDot8KEXBio1sRWqE30vRmMwz2tSLcMYvvuNd8PE+I8OYe5tLxh35AN/
 CBGII6ZUyuJRWhCnJIY3zG5lL5DfgznMkU7iVljZWeYlcKlEkOTeT/flgAg==
X-Gm-Gg: AZFdTZeaI+tDX4hZUxdI/Mf5ULrXw2BPKrkpNOns4TsDqvQB3RNffGImt6c7LggIvhT
 myV6QAWtzVCtSGYce2kIC1tfZsP4JMyBfAARmd7h2eME+XnXj7l5zhHdy2k++bEWy5Ym6TLOG9C
 JySnYSHVXt/yzqpRYanT0MXvFFPIW5K0lfuvK8ZgAhAgSQ8jJdr1zyn3TIwRaH0amOudUGOu1uo
 ahCNhMCnbm9KXblOsJHsDvZEj/QBehyJRKwaUXpjd2RMQBdB+5DPF8FqiFAQJwNub565XqJ7bep
 mCQpmkOVOTkzVICJyg4i4VP0h+S9ET4FziBZPybn4Ifocc9w2ydBd4Rgyzzul0fG4bYnBZTH58d
 SbEjR0IfeJPfuGMLycW7a0amEVShQXHHWurzIdKhSgZ4iySi4IBC0ymhI5L1zkbp3a6Jz9lpb+W
 Kfc7vyityaiJC/D/PtVsB0
X-Received: by 2002:a05:622a:48e:b0:55e:486a:e387 with SMTP id
 d75a77b69052e-5608f48ee5fmr359128361cf.54.1798463574573; 
 Mon, 28 Dec 2026 05:12:54 -0800 (PST)
X-Received: by 2002:a05:622a:48e:b0:55e:486a:e387 with SMTP id
 d75a77b69052e-5608f48ee5fmr359127591cf.54.1798463573857; 
 Mon, 28 Dec 2026 05:12:53 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9248fb96536sm195801006d6.4.2026.12.28.05.12.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 05:12:53 -0800 (PST)
Message-ID: <e3c152a0-16ad-4f60-b63c-45eefc5e8b51@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 10:12:50 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: compare only the low bits of mcontext with
 mhvalue
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <179830195973.2625966.17574994830182029947@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179830195973.2625966.17574994830182029947@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b326057 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=LOiJBY2ZAewbUlUVdwMA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: _hn4Ge_kZKrz-29ubisZjoGE-QZZxqAo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1MSBTYWx0ZWRfX/lFnO+QlokYz
 R4K7h+VpncqMQY9i75P2PEcu5FbAEPWqYnJzbnYAfcfOFDrcMBk2+0LJKTb5GOtXrNf5cu380tl
 J9TEhvHPZF/nYIQldhkJJ8D9nwowzic=
X-Proofpoint-ORIG-GUID: _hn4Ge_kZKrz-29ubisZjoGE-QZZxqAo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1MSBTYWx0ZWRfXxz2bOQoo+2LI
 ddVtaQwsPnOTGKLDWNsHfIc2runjsOdEMIXMD79L5TXqeKTXLoV4m8q5hQnQoBcQ5oZCtloLvsg
 ulZdSysZtdSKbeT8XyykQw/oqTC7AqdWOOrg/yzuhyfNdKwfAguAEM1YyTfs+B2t79TlkAp2ZBG
 dW1eOaXS0dwmZlCyLHBUbwozkeuOG0AFV9XNJ5uap7CHWV3cRnJmRaFbaZK9CaaI1dBVMsqD2p9
 2d4l2XlbnK+XEc5r6XnGZP0ZUNgPUlOeIz2ci/ROC1QIBOdgPnPMm4SPsKWZ2kkdAd5vlIMsyfo
 tlagS+d3Ve8CWXdNIOgXRmL7T9V375AYWafLD6iODD8kQgkd4ZX+eyBakRqnPgbzkPiwuT62BjO
 z/U/VouJE8Uz6MmR/7BrU0fzdpIDslbq2nYSW2q7jIlaT0uE87Gf/bJhFlbteVHle34Vf4ziJeS
 Mq0/IqvlEikNYkxzmZA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280051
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



On 12/26/2026 1:19 PM, BilalAli10x wrote:
> With textra mhselect = 4, the debug spec says the trigger only matches
> if the low bits of mcontext/hcontext equal mhvalue. mhvalue is 6 bits
> on RV32 and 13 bits on RV64, but with the H extension mcontext is
> wider (7 and 14 bits). trigger_textra_match() compares the whole
> mcontext with mhvalue, so a trigger does not fire when mcontext has a
> bit set above the mhvalue width, even if the low bits match.
> 
> Mask mcontext to the mhvalue width before the compare.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5269


Fixes: 6ffe9b666975 ("target/riscv: Add textra matching condition for the triggers")

> Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
> ---


Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>


>   target/riscv/tcg/debug.c | 6 ++++--
>   1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
> index 988bc81..3e75b0c 100644
> --- a/target/riscv/tcg/debug.c
> +++ b/target/riscv/tcg/debug.c
> @@ -395,7 +395,7 @@ static bool trigger_textra_match(CPURISCVState *env, trigger_type_t type,
>                                    int trigger_index)
>   {
>       target_ulong textra = env->tdata3[trigger_index];
> -    target_ulong mhvalue, mhselect;
> +    target_ulong mhvalue, mhselect, mhvalue_mask;
>   
>       if (type < TRIGGER_TYPE_AD_MATCH || type > TRIGGER_TYPE_AD_MATCH6) {
>           /* textra checking is only applicable when type is 2, 3, 4, 5, or 6 */
> @@ -406,11 +406,13 @@ static bool trigger_textra_match(CPURISCVState *env, trigger_type_t type,
>       case MXL_RV32:
>           mhvalue  = get_field(textra, TEXTRA32_MHVALUE);
>           mhselect = get_field(textra, TEXTRA32_MHSELECT);
> +        mhvalue_mask = MCONTEXT32;
>           break;
>       case MXL_RV64:
>       case MXL_RV128:
>           mhvalue  = get_field(textra, TEXTRA64_MHVALUE);
>           mhselect = get_field(textra, TEXTRA64_MHSELECT);
> +        mhvalue_mask = MCONTEXT64;
>           break;
>       default:
>           g_assert_not_reached();
> @@ -422,7 +424,7 @@ static bool trigger_textra_match(CPURISCVState *env, trigger_type_t type,
>           break;
>       case MHSELECT_MCONTEXT:
>           /* Match if the low bits of mcontext/hcontext equal mhvalue. */
> -        if (mhvalue != env->mcontext) {
> +        if (mhvalue != (env->mcontext & mhvalue_mask)) {
>               return false;
>           }
>           break;


