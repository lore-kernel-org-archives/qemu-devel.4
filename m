Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886BC606A682
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 12:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F/WRAIX/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GEp80gSC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi9Sc-0001a2-C0; Mon, 28 Dec 2026 07:04:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xi9SH-0001XS-5t
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 07:04:05 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xi9SE-0004HV-Bh
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 07:03:56 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BSBpPcQ085232
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 12:03:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 6DAHApDAHPJNd71iGD9AmOaHs+GhmyRg3jYFLIUevfo=; b=F/WRAIX/G+dn4XN7
 yEA8njPDePgAp6rutk5OcjfQ+ZvoKRJhai8a/x5rZIaf9TYaCf6vMq+D97MNJEkT
 9f7Q/9JIcZdmqRmn6sNVGNqtcIkJC/s7JscimPqJhRUXVRudRevkUu8M+T74AZJS
 vbeXP/HZmloi0xQ15aR23gti8VCpkfnJng+FJFqYru4os1tCPz0kO1EjV2a/xx2i
 2F3O/hsAlRDs79q1Too9C8e3gq4H/ix4+KP7z/XgC+UgJAehQduv49GjqyQSjDsF
 scuWDTryWlcUYgnESbKo5BKfWh0HsUoND+nazbmpISUMH9HNp52Vx6cVDPgp3mAD
 ZHKUAA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh54je-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 12:03:51 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-5604a2e01a6so48665251cf.2
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 04:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798459431; x=1799064231; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6DAHApDAHPJNd71iGD9AmOaHs+GhmyRg3jYFLIUevfo=;
 b=GEp80gSCpAo4WMiaSJ7SMSGEYbUTQ8N7KIIcfX3X2rHFJEPPA6gg6s8v38VYin7pOb
 EdBDn2XB/K8ng+BDhuXOPnZRjVxEMn4dx3L7gDee0VE6lv4ww/X/JNCUET1429zs8NUi
 7S/bCtMj6uZWhSRaM9SW8fqbXGlF93TB2HTv7wlIAVVLVxjWntHQIwLK2AtCz/87YoZw
 g6KIXzmrLBaOD4Yot0+4+9pxKmKaXPDGJfblF9xn8giJuy97XqReKlc/nB7s0YLNeq9r
 wH3CxOhrpkY5FiOf/g+cPdvLZU9JxkhWebWQUrLl2wVr98jbSJX6QKPcIzxWxGV8CNYc
 F7TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798459431; x=1799064231;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6DAHApDAHPJNd71iGD9AmOaHs+GhmyRg3jYFLIUevfo=;
 b=i/oM8N3wtgYFWE5SjyYjEgktQ14N/ETxGkv6NcHYDeve/Jk+GdCVLTJG5VurQjtIcD
 9ga18BV2GrIcKYll/7D/1c5GrUZj6Wh27+yWRofConS+5RonywAWUAp1U/Oplh7hMLkx
 f5fd9Go0uMH8ryj3k9aaqrrrecsKKKdwwGNBk9Xsl5TYNBUWw1UyRASrXf8TQ7/MdU+P
 4kcakYb4aGj+fKVTmkm4pA0ySES2VU3s6SEjM9UgIwhEsRkIur3x+jbc5cEDvaax9Z8e
 sxY1aRFDYfd5s9Jup0cYCXAGzGnbMMIxpoZPSFRiC2MOgVLghX9sCXi+zpmTsHmM+GHv
 QcOg==
X-Forwarded-Encrypted: i=1;
 AL+hErG+nnSde43tVV4rEAnuhggVzYgde0JEsTlFs/YnVt9BuH1duUxuT9u8CgM0lbjv9Aw3+pfJ3fxjQwno@nongnu.org
X-Gm-Message-State: AB4q+uHKo9FVBl8c2JdtNG21tsFiBxEzYJyz3j5TaXp4rvZrpAYLYwJj
 RbI+wC7gCA55VQrQLiUlExQ2aIV+vUZvrRh7JjQr2oDl1LRy9UmHfYocv1WvQqwEb4PNcsXF/AF
 zyqVwW7udzhAej/aUcsqDVQVhjO/84qZ1tf/eaZ/n9ykjq5zIWFMLEsskkQ==
X-Gm-Gg: AZFdTZfsao2oxEBvaO6vUpHYK+R+MrZTtALHt8nxqdRjoreMR7DpaSuFgBvEtoX5ePo
 cTLFdF9dH9REgkBs6DM1PPWHyw56mDBLdwXLOlYhvFkA4xrcVyIUsPioETWvHf+LYRD8fbBkCQp
 /cRx5h4PgskRmOmiKnNvkRQVuMzUAK2fUPFeckYEUOK4wCzH/3wi5QRah03odOFK3wDw98L++g8
 4Xp8rcnEWmDDh1Ew5SkZxOk06H2NGkGiLwN0yFkpIOYJ2dbF5K0ZfFnlc7kN1b6erJHhCuXkloV
 A+qPSxFHrgHqZ/zjD1mX5BJntFpYVgCObMTZxqy4XsqOa9KdsfXcGlZ7WWYPimabYjMnCy/zKDe
 zuPJokvuneCP0hwYuNHlW0HT7reyx5Wq/0BdEUK8WXHLG2UTDsLdRX74R5alVG/mlSQYxnXjdj2
 sgx5rob+ESR3edhSXCL1ZK
X-Received: by 2002:a05:622a:5d0:b0:560:8046:aa0e with SMTP id
 d75a77b69052e-5608f47e2f4mr401538841cf.43.1798459430687; 
 Mon, 28 Dec 2026 04:03:50 -0800 (PST)
X-Received: by 2002:a05:622a:5d0:b0:560:8046:aa0e with SMTP id
 d75a77b69052e-5608f47e2f4mr401538291cf.43.1798459430257; 
 Mon, 28 Dec 2026 04:03:50 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9268410125csm26057796d6.30.2026.12.28.04.03.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 04:03:49 -0800 (PST)
Message-ID: <04ca0a4a-0858-48b4-a31e-c2ef83f36e41@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 09:03:47 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] target/riscv: add ziccamoc, gate on zacas
To: Trevor Gamblin <tgamblin@baylibre.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
References: <20261222-ziccamoc-v1-0-bbdd8cb24e8e@baylibre.com>
 <20261222-ziccamoc-v1-2-bbdd8cb24e8e@baylibre.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261222-ziccamoc-v1-2-bbdd8cb24e8e@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0NSBTYWx0ZWRfX5kwi7j1EzVAe
 JD2HhAdgmwLdfxHkN+D4TWqv7WoCluRjtQLy2A09mbKrEGc+If7lu1aoRo8iWWB6Zq7Vyvrax0d
 LWrhxObfRFYohBjvzP9ir6Nw9+qG1jeYSDOQCROJHVmx75x9qlOHUAFwRwg9HYEkmhC/j/pW/pF
 iJziwjyhqWS0scvI3eamqwowYTjPd+nvPrn1Z7OTTYxHTAueGTPfVyvS/2fWLAN3i12cN4s55y3
 HWDRn9Txue8f0xEwJi7Vu1otzOVrXbrh6Xo7Nc8HqMGYZG88t96PvVg9EV5g81V1fznlpn76FCn
 ABnOUORfQJ1YtZP+wB8mGvRKR3/8+NopMAk0i3T/TZzeCN4cJ3K2Bdk1o+6rR1Fjz3DRLPsoVfm
 5IX3G7GrbclNvg9Au9SIIAztS6Zsj2lovJ+QS6kXQgDPKas4UpvnqTDnYRZOa2s7oDScKPLmxjm
 MqtzUZafrE+Ht2T9NVQ==
X-Proofpoint-ORIG-GUID: dfe-RcePp6jo4-yAZVOTYmZLgowSPpCl
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b325027 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=tqy65RwrAAAA:8 a=xvfqbYfxAAAA:20 a=IpJZQVW2AAAA:8 a=lolkO0EdzKnzTNxiSPAA:9
 a=qcg49hLlgF0N60+LroqrWnV/Vu4=:19 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=2uh6W3AJ8vSoechDVqTH:22 a=IawgGOuG5U0WyFbmm1f5:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0NSBTYWx0ZWRfX6HaZ6u5XqXkR
 3wAC4VgBYyUkiRnDbZ2/aaABSUITUH83I3PqWna2fuWN+I71bygZPAynDZUuRTpIsnD9Qa88hhq
 SiWJMsdpDZaSBxUJ2zvNO/gSDc84bT4=
X-Proofpoint-GUID: dfe-RcePp6jo4-yAZVOTYmZLgowSPpCl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280045
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/22/2026 6:13 PM, Trevor Gamblin wrote:
> According to the AMO PMA part of the RISC-V spec[1], "Ziccamoc extension
> requires AMOCASQ-level support in main memory regions with both the
> coherence and cacheability PMAs." However, Ziccamoc is not currently
> advertised for CPUs, even if the Zacas extension (which defines AMOCASQ
> support) is included. Add it with enablement gated on the presence of
> Zacas, since Ziccamoc requires it[2]. TCG doesn't have a cache model, so
> it can guarantee Ziccamoc whenever Zacas is present.
> 
> With the change, CPUs with Zacas will advertise Ziccamoc.
> 
> [1]: https://riscv.github.io/riscv-isa-manual/snapshot/spec/#sec:amo-pma
> [2]: https://github.com/riscv/riscv-unified-db/blob/main/spec/std/isa/ext/Ziccamoc.yaml
> 
> Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
> ---

The logic is correct.  We don't need the extra ext_ziccamoc flag though.  Since
all we're doing with it is:

 > +    cpu->cfg.ext_ziccamoc = cpu->cfg.ext_zacas;

Might as well skip the new flag use ext_zacas directly:

 > +    ISA_INTERNAL_EXT_DATA_ENTRY(ziccamoc, PRIV_VERSION_1_12_0, ext_zacas),



Thanks,
Daniel


>   target/riscv/cpu.c                | 1 +
>   target/riscv/cpu_cfg_fields.h.inc | 1 +
>   target/riscv/tcg/tcg-cpu.c        | 7 +++++++
>   3 files changed, 9 insertions(+)
> 
> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
> index 57526ae118..968890b863 100644
> --- a/target/riscv/cpu.c
> +++ b/target/riscv/cpu.c
> @@ -168,6 +168,7 @@ const RISCVIsaExtData isa_edata_arr[] = {
>       ISA_EXT_DATA_ENTRY(zicbop, PRIV_VERSION_1_12_0, ext_zicbop),
>       ISA_EXT_DATA_ENTRY(zicboz, PRIV_VERSION_1_12_0, ext_zicboz),
>       ISA_INTERNAL_EXT_DATA_ENTRY(ziccamoa, PRIV_VERSION_1_11_0, ext_ziccamoa),
> +    ISA_INTERNAL_EXT_DATA_ENTRY(ziccamoc, PRIV_VERSION_1_12_0, ext_ziccamoc),
>       ISA_INTERNAL_EXT_DATA_ENTRY(ziccif, PRIV_VERSION_1_11_0, has_priv_1_11),
>       ISA_EXT_DATA_ENTRY(zicclsm, PRIV_VERSION_1_11_0, ext_zicclsm),
>       ISA_EXT_DATA_ENTRY(ziccrse, PRIV_VERSION_1_11_0, ext_ziccrse),
> diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
> index ebd7694ecf..b4e0429e27 100644
> --- a/target/riscv/cpu_cfg_fields.h.inc
> +++ b/target/riscv/cpu_cfg_fields.h.inc
> @@ -128,6 +128,7 @@ BOOL_FIELD(rvv_vsetvl_x0_vill)
>   BOOL_FIELD(ext_svade)
>   BOOL_FIELD(ext_zic64b)
>   BOOL_FIELD(ext_ziccamoa)
> +BOOL_FIELD(ext_ziccamoc)
>   BOOL_FIELD(ext_ssstateen)
>   BOOL_FIELD(ext_sha)
>   
> diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
> index 561371294d..046dfbeb1a 100644
> --- a/target/riscv/tcg/tcg-cpu.c
> +++ b/target/riscv/tcg/tcg-cpu.c
> @@ -521,6 +521,13 @@ static void riscv_cpu_update_cfg(RISCVCPU *cpu)
>        * implemented those operations before being split into zaamo and zalrsc.
>        */
>       cpu->cfg.ext_ziccamoa = riscv_has_ext(&cpu->env, RVA) || cpu->cfg.ext_zaamo;
> +
> +    /*
> +     * ziccamoc guarantees that main memory with cacheability and coherence PMAs
> +     * actually support the amocas.q instruction, which is implemented by zacas,
> +     * so gate ziccamoc on it.
> +     */
> +    cpu->cfg.ext_ziccamoc = cpu->cfg.ext_zacas;
>   }
>   
>   static void riscv_cpu_validate_g(RISCVCPU *cpu)
> 


