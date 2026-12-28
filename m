Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BAC606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gzGn004P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QxQXjDdG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiAYy-0007Wq-22; Mon, 28 Dec 2026 08:14:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiAYx-0007WR-7Z
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 08:14:55 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiAYv-0002NJ-9t
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 08:14:54 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BSBpPsw085229
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 13:14:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 eECajTt1qSVIz2CJLKcvwWkXlz9sbZcakWRmEFrXIV4=; b=gzGn004PPRByFEUH
 lbRF3fq9QBzWIf/IZ/Mg7YYeSuhaVzjanoHdc8wl3ZrWuXTr/TuUQX/fjyAM+0RR
 gPebPwCJg6jhagkGW2wonFgEfwxY5eRRfzsgdeX4SlLKxtCyM1RDad5d6eejMaSd
 bUlNswuEiw8J5HfhCfqX9V6VfVgfyMBfY6xL2qu0yeFCxnYeJFGnPd/46a83lbo5
 nxt3rnN2kAddT8uicznLsRa/xhuOLUJrtfAuTCDPcy/d/zK3/Shx+1YO0+CWI2zg
 FW3Ti0QixbfoZA8253WIPQmrNEtXSVNZ0cUXG2l8bXBvIoejkH/u6/ZkWwLLtqaU
 I8g8Ew==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh5aqj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 13:14:51 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94e82c0d587so837476285a.3
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 05:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798463691; x=1799068491; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=eECajTt1qSVIz2CJLKcvwWkXlz9sbZcakWRmEFrXIV4=;
 b=QxQXjDdGThItw3+dYpPZVgfi/ydtIF9hT3V8ZAaILAtewSVEDF3O2s9kYO7smXQe6g
 RTrzP1oIkQb/hJml2e3VFBXwOdQdUgmPM1QPrhaBHiOsxa73iQz/ADLEbDwZp/alzyP9
 qejbVIogcBYwVo88AvUwmSlzCZZPOum2lRgZzSfhSmq3oI5opccQ0wu8fOSpaOrXEiVO
 bclm8fwnp7msq5efA/F18brF7HMyNqL5plzauS0QZhDKAiIiIObjKFqtPZE04V0NmfiI
 I9/zh7QzHyKbcPsMc1oGkIIdQZmsZdG0ZDVOnEeEZI4lIJzE9P1yLEw3sWsO3927GQaZ
 N7xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798463691; x=1799068491;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eECajTt1qSVIz2CJLKcvwWkXlz9sbZcakWRmEFrXIV4=;
 b=qzpjcbrAmMb5lEBGSWI0xDoZdnUSP9eBt3thIQPQLCFOQdtuSm6py+skFoI9h+NmgJ
 W/N9GzPXbPFui4rxVTRrVGUg1EHO/Tw3jH9goJTlzaeXpLsT1H/kS+Ck85pmT+4tvnJM
 fcZn4ZflrIKBVYyXz8S16PFGUKX3cngNq5mUUDuV4fv+hZ5k6tW9F94N8PN/q8y/PaPc
 7Un/hu0iGMMcz78yGteWpoZ+xfx39fKtz6mZlvypOm5bYfrb6cuwpb7SjOQaeOcRT4b9
 8TGMQFMdvmNkEii+DL7JcZNuQdjfRnXlAscEVHM9XDLD+rocc+WXcIK7dcQpDAzd8SDz
 5DRA==
X-Forwarded-Encrypted: i=1;
 AL+hErHUjEKOKPjnYlcDiz8I3edigFGOMonPU7Bjz678HDvIoAcMycbYuKzL+265vXMe4oa+YnSBxqN+bI6g@nongnu.org
X-Gm-Message-State: AB4q+uG5i0IGoa4/qPtLGgCM+S928itmzVnSrtOfZc1gcgTql7wm+BeA
 b3egkt+irMkNCCiPG3592Io2YDV9B8fGT5cA0pytyGGCqLYyuY1gEEj7jC7XblbkSJIHx2f/SuR
 a5XX9TAxXn+bIesl2zi47dQi+c7bdkB15O5AGAnXGjfzQrfMajZM3mBLIFg==
X-Gm-Gg: AZFdTZfglVVx0xcU6+T/MgKySe6Lu+d1zesa5rTri5maB4iqCds9Bo8yeqqUKGFuirN
 d7WLO+4K9QvtpnTqPkCS5qpjZz/+ykFeX20JYi+JGtIOk4HjqskHz3tRmZqMKV9UN0sGnjDcXC/
 ztPdwZ5FYTrPWUfrlqcUm2vc0SNg6EeJcguz2UCBcpvvicnmCHG7gybbnakmDsyOh/1kwZcL8pX
 nfH9HT65lntlaCuIthRY5Qz0kBZQyo8qG32kwBsb9LaNnYJTYI1MprlKFno/KxFyCpWWhoES201
 Ga8Kw2JDtvF8UlIE+UenW/su3a9hPnCGvQh1KenX3pFIuc4ctZK1xrDNf8+Uqj92VTMl/mJaH5Q
 NwYIypCTvviE1AHAKbfAW0mESdh3ufZsM8fP+MRhEA6W7PCO864T3yL6kQq6Dr7UwaAsH4cQqee
 3BJjeaUwsYUeKLEP+hEKNA
X-Received: by 2002:a05:622a:1a83:b0:55d:3669:e04e with SMTP id
 d75a77b69052e-5608f45de6emr315160081cf.22.1798463690767; 
 Mon, 28 Dec 2026 05:14:50 -0800 (PST)
X-Received: by 2002:a05:622a:1a83:b0:55d:3669:e04e with SMTP id
 d75a77b69052e-5608f45de6emr315159661cf.22.1798463690349; 
 Mon, 28 Dec 2026 05:14:50 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a4cfcdbsm228764461cf.2.2026.12.28.05.14.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 05:14:49 -0800 (PST)
Message-ID: <30709241-5bee-4240-817d-73e09d932d69@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 10:14:46 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: use the RNMI exception vector only for
 traps from M-mode
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <179830030773.2316723.11989728782522126405@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179830030773.2316723.11989728782522126405@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1MSBTYWx0ZWRfX2i3/VfHyJ4Am
 lwEW4EaIU7qkHrFy0pc5iK2491JAwPENXul/rgCyIolP88c2lL0k6LjlxMXctM352CXdbAz+FWS
 Qi40l85cy6Qg9kUPpWdtuIpwbMbnnbI743ag4bCIxuKfkzC/ZwuGdCDu1dJ/RJy8uuXjQF+AqRj
 E3rOsyNwkRMzgB0nrHXt/I1CxQht3d8+KYEObb70RZXwUBHjediIjxx68m51+yXaJR5SR7TCeX5
 KfJ1X0J1JSXL3PepbZxCxCgKd8oSOrfeEbQs4R8PneboY3KZMeEnhjT3A0u5t167IgFtc1vnxMF
 Lc/utTrsWWniWhBaDAgkYr360dPYZfCEPxJJwh2w9VTLIsV87UHEDrIK1aYMXLy7zdK8FRSRsZ7
 CPLT99OjLAmUwpbBLMNkc8QZAITiG2XZ2gNYk34j6fzxNUhQF27KlwsOZ2A+Kw96GGyAxsagF4d
 8Es47MOuXKKNT44ejiA==
X-Proofpoint-ORIG-GUID: cPJ90sRL5p6fC-uHn8E2ORZJfMx6Qxoc
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b3260cb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=Q8Z7NTIyqPGQqP0wYokA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1MSBTYWx0ZWRfX20g4T/z0McSy
 7MoTInihmuu/f+rUGs+3Bv28+r4xvg0WXRhhAJ3gHaJuN9Knx971xbslaPk9pKbYVS7/oww06He
 nFaAI8HrtBsySFwEpHbaxCJoTB/06mQ=
X-Proofpoint-GUID: cPJ90sRL5p6fC-uHn8E2ORZJfMx6Qxoc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280051
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/26/2026 12:51 PM, BilalAli10x wrote:
> The Smrnmi spec says that if the hart takes an exception while
> executing in M-mode with mnstatus.NMIE clear, the pc is set to the
> RNMI exception trap handler address. QEMU does not check the current
> privilege mode, so with NMIE = 0 (its reset value) an exception taken
> from U, S, VS or VU-mode also goes to the RNMI exception vector
> instead of mtvec.
> 
> Add the missing env->priv == PRV_M check.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5273

Please add a:

Fixes: 00af7d53601b ("target/riscv: Implement Smdbltrp behavior")

> Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/cpu_helper.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index fa891a9..e31b14b 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -2446,6 +2446,7 @@ void riscv_cpu_do_interrupt(CPUState *cs)
>            * the RNMI exception trap handler address.
>            */
>           nnmi_excep = cpu->cfg.ext_smrnmi &&
> +                     env->priv == PRV_M &&
>                        !get_field(env->mnstatus, MNSTATUS_NMIE) &&
>                        !async;
>   


