Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29EE5606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OW59nAlS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MsvEjIrp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiXfc-0000XU-Eo; Tue, 29 Dec 2026 08:55:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiXfX-0000Ws-Lx
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 08:55:16 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiXfV-0004pA-1E
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 08:55:14 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTBkWUH2931386
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 13:55:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 3ygbTP7oaH4t9Hd57+erjlt5ppj7ZYIDz7PfBJ6i9vo=; b=OW59nAlS76FsGmUP
 uOpnkpHG2hsafddESFyyioJY0/oiKHxiP0pz+ADR3H1YQodgUWh/nMYJKwMFePpt
 DT/c+NV9GaUtR7EsII90GURO1BRVTLYWSgTgqAMQiz51JuuBNe/2D39cPhmkqoru
 gsyb34lfNWqOD4UEbwuBMCAw6wWtDKDnyYuVJPgYSoYZqdHqvkWseQhD2enKInWE
 L35olMlKxFSSM9Si8VuHnxNlz1v/YyOeYoelFzThCNsTusm9evuesYvI19BYeV+f
 1+JSpRSNgovvv4UK4v3vifyQjVmhx7LonqeBlV7sse1MwafuxZtyYxSvjEqYnNAg
 8rH/og==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qjnfu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 13:55:08 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9531089004bso1222645185a.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 05:55:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798552508; x=1799157308; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3ygbTP7oaH4t9Hd57+erjlt5ppj7ZYIDz7PfBJ6i9vo=;
 b=MsvEjIrpdxgJfBreOPIvkoIzc25uJZaXFL5WZ0aIr+gAm+UBVyicD2PApAhkrSZqBk
 sVOWuffHfE5848VTYOq0/bWHAY2PRHBadsPlfMHPqBTTOqvoBgz5uYLgoOEhgLPF/Xf1
 qdfSJlXEKsUhzRxouAqlkYQMYW1gBlNaVq2jVUlviu/apOKYurdBQSVAP/a+VYyf6eo4
 L3Y6grZc8GvhvTlmDQJFSZXuiAgW/ebfAMwvvDi6gV4YoM6I9Z8gGb2eFDCY6Qz3iQye
 SCkIpb0CYy1lOny2N9u1aj30Ov821pj0SqubfJ+QgRUw2sCeLFFucf+iQlOqVe76eSt5
 TtnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798552508; x=1799157308;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3ygbTP7oaH4t9Hd57+erjlt5ppj7ZYIDz7PfBJ6i9vo=;
 b=FGZBRgPXkBTuRg22XOgAMsbUfoq9W/EUOePhj+v7nhnXepNXpYFn/O8YVppj1f21SW
 ijA1jGUs90onXH3MhoQV2Spyt6CawE9CTK29HDMhwvop7NFmainkBRWl7T9jelgc6ILy
 6J6ddRaQbece9D3n6Fjny7zTSlt88a5E5Q4usJ1vyocmJfpCMdFHVALmT2J9oSbXJhGc
 /rjktWXW5m5Lt0zZRnTrJ2XXpYV9ikQ8uSptueMuyuAxVHlwG6Oh7L5BruensxTMS26D
 ShraOSy95vWFD0AnoWavdaby+4qpkKvZw8oVq56/Ja7EPmj3bqSLAWEGf1l5FWzWQA5D
 35vA==
X-Forwarded-Encrypted: i=1;
 AL+hErGyBQG58O+5HSNIB5Gr/fOX+CNDAIlZah9EZR3AdsSsZE3xL1/ZHowXrg9r2SdGN0c4P0sQEqiE9umk@nongnu.org
X-Gm-Message-State: AB4q+uE2GQskSSoC7oUKr/F6gEOZWirHnz7HWvaRarC8nnmvK/1J9Hz5
 hPNwpzlImYQBy6xSkshrs8z17SrZ9Z67Ntspu+DiV/6dUxSR3sFC6KbSvHq0lb3iWzYZhdKLome
 G/8uP3ZIxxMHJIl53w5BSCmf944VFmNeP5OPG3Ue7Aq1xXIpHFbhTDGxReQ==
X-Gm-Gg: AZFdTZdMip+r1RUtUfFakmcNEZl/GZ/dOEtd6FZeDM6kb7ctRQAYQCtnduE/fBQpbLj
 VfzbqIvlxy/YheKVBDyFUBruC3eV0wbH3kTyhwFoFbCw3e5UEMFyrJuFQ8HiDvmOTp9mfEQx3p2
 IENmG3i+praOwpSBEPVm7t1EfA+ClYuCn8XTwL4UBRFYUui8aK76S9JMvvUMllfO0ivd1EknjK6
 8ekAOMrKvrwd62PBXYmELCOKvPkRWcihIr/T4mXZNC01IBaUzbkDrTfDs/yx1M2FPEovS3Yw8+t
 9KqbAWQ1c873T3kGUIkgw/RPvSu423pvJhNWE+jDjkckjSQcexMozmksdZhw0cs2C0Di2n8u9of
 oCyT6zARgykpqz3vo8RA84Fe1jQlwJlAa8FsewurZQ1npAE/f9vo22EBmYRkXGXo7ZBTDWDbc+4
 KM4q/HwEpf8SlxA5oNCa2M
X-Received: by 2002:a05:620a:31a1:b0:94c:9f1b:82b6 with SMTP id
 af79cd13be357-9562c8c0c31mr3605110385a.39.1798552507539; 
 Tue, 29 Dec 2026 05:55:07 -0800 (PST)
X-Received: by 2002:a05:620a:31a1:b0:94c:9f1b:82b6 with SMTP id
 af79cd13be357-9562c8c0c31mr3605105685a.39.1798552507056; 
 Tue, 29 Dec 2026 05:55:07 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951df522d83sm2326755685a.18.2026.12.29.05.55.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 05:55:06 -0800 (PST)
Message-ID: <c428ef0b-f692-450d-8e5b-071a72fa61c7@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 10:55:02 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/riscv/xiangshan_kmh: Add virtio-mmio transports
To: huyaobo <yaobohu@hengyijiyuan.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, wangran@bosc.ac.cn, alistair.francis@wdc.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <20261224114617.186616-1-yaobohu@hengyijiyuan.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261224114617.186616-1-yaobohu@hengyijiyuan.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b33bbbc cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=Y1cTZM0DAAAA:8 a=EUspDBNiAAAA:8 a=NnyBbwBVNoBWaMoWZwIA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=-8VD9NM1oAU_qZ_IhjtB:22
X-Proofpoint-ORIG-GUID: H-gtdxXUm2gqldaA0vVTaJgvuJOeGoEV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1NSBTYWx0ZWRfX6+Mrky5DyJxM
 GN9y23MEFcoEqnHUxsXyGNnvcqoKbCaW55DSh+GTcfpWGStftE7DyjOXl7i2lw9FX9iGkmEze32
 IfNezdBgrux2HfGX2SV1fa51RemBZa4wd6MQKg9VYGM7M40Aq3CRt5FXZzhQSWWT+JDcQfniPiQ
 ReZlyikrdf2LIwocZAt0XSZTDSG4cXCLGH89h2WteL1s9U+PqlZLhB8xBRM+vIjBZdeP0g6JIlY
 bbxZLAhn+6LXWlXH4e862aWlLiHy55AJtpyfobsDHUdDnB4itjaxo+sIWmHvkxnU+kzRxPIqdNV
 BG7LA6MpQsGqeIfyxh27zN0Us6f4VZDLBgKlfIiT4m025Ew2MX8U7Hcr/t9rnc0UbPnFQJI7x1l
 G6lgCwYei0mjfvMCO8T73dNySEU4fQsdkClj6Y/lbEdr55kqInl+Ht0z7qXPVEV38pDtYqDki4x
 HAnBsYLcchnIHCOJ4ow==
X-Proofpoint-GUID: H-gtdxXUm2gqldaA0vVTaJgvuJOeGoEV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1NSBTYWx0ZWRfXz1Iyvl4unUo4
 FZ+61128TcJuPm76FJ/KfX36XRCdU1Ek/kA7jrjEjt/W40psq6Nb+GaI0CPkm7QKpj82B0qNXuL
 NxLPswVA7sedSmioURkPBLNcMHWoGe8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290055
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/24/2026 8:46 AM, huyaobo wrote:
> Add virtio-mmio support as this machine has no block device, and
> it boot os by opensbi payload, but the opensbi can only add one payload
> so there is no way to test opensbi-->edk-->kernel chain.
> 
> Signed-off-by: huyaobo <yaobohu@hengyijiyuan.com>
> ---


Patch LGTM:

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

But it would be nice if we have an ack from the board maintainer (Ran Wang,
already in the Cc) to be sure that adding virtio-mmio support is okay for
this board.


Thanks,
Daniel



>   docs/system/riscv/xiangshan-kunminghu.rst |  1 +
>   hw/riscv/xiangshan_kmh.c                  | 21 +++++++++++++++++++++
>   include/hw/riscv/xiangshan_kmh.h          |  6 ++++++
>   3 files changed, 28 insertions(+)
> 
> diff --git a/docs/system/riscv/xiangshan-kunminghu.rst b/docs/system/riscv/xiangshan-kunminghu.rst
> index 46e7ceeda0..1c6c8db6b5 100644
> --- a/docs/system/riscv/xiangshan-kunminghu.rst
> +++ b/docs/system/riscv/xiangshan-kunminghu.rst
> @@ -18,6 +18,7 @@ The ``xiangshan-kunminghu`` machine supports the following devices:
>   * Incoming MSI Controller (IMSIC)
>   * Advanced Platform-Level Interrupt Controller (APLIC)
>   * 1 UART
> +* 8 virtio-mmio transports
>   
>   Boot options
>   ------------
> diff --git a/hw/riscv/xiangshan_kmh.c b/hw/riscv/xiangshan_kmh.c
> index a234c5f352..81abcd8eb8 100644
> --- a/hw/riscv/xiangshan_kmh.c
> +++ b/hw/riscv/xiangshan_kmh.c
> @@ -38,9 +38,11 @@
>   #include "hw/intc/riscv_aplic.h"
>   #include "hw/intc/riscv_imsic.h"
>   #include "hw/core/qdev-properties.h"
> +#include "hw/core/sysbus.h"
>   #include "hw/riscv/boot.h"
>   #include "hw/riscv/xiangshan_kmh.h"
>   #include "hw/riscv/riscv_hart.h"
> +#include "hw/virtio/virtio-mmio.h"
>   #include "system/system.h"
>   
>   static const MemMapEntry xiangshan_kmh_memmap[] = {
> @@ -51,6 +53,9 @@ static const MemMapEntry xiangshan_kmh_memmap[] = {
>       [XIANGSHAN_KMH_APLIC_S] =      { 0x31120000,        0x4000 },
>       [XIANGSHAN_KMH_IMSIC_M] =      { 0x3A800000,       0x10000 },
>       [XIANGSHAN_KMH_IMSIC_S] =      { 0x3B000000,       0x80000 },
> +    [XIANGSHAN_KMH_VIRTIO] =       { 0x10001000,
> +                                     XIANGSHAN_KMH_VIRTIO_COUNT *
> +                                     XIANGSHAN_KMH_VIRTIO_SIZE },
>       [XIANGSHAN_KMH_DRAM] =         { 0x80000000,           0x0 },
>   };
>   
> @@ -102,6 +107,7 @@ static void xiangshan_kmh_soc_realize(DeviceState *dev, Error **errp)
>       const MemMapEntry *memmap = xiangshan_kmh_memmap;
>       MemoryRegion *system_memory = get_system_memory();
>       uint32_t num_harts = ms->smp.cpus;
> +    int i;
>   
>       qdev_prop_set_uint32(DEVICE(&s->cpus), "num-harts", num_harts);
>       qdev_prop_set_uint32(DEVICE(&s->cpus), "hartid-base", 0);
> @@ -117,6 +123,21 @@ static void xiangshan_kmh_soc_realize(DeviceState *dev, Error **errp)
>                      qdev_get_gpio_in(s->irqchip, XIANGSHAN_KMH_UART0_IRQ),
>                      115200, serial_hd(0), DEVICE_LITTLE_ENDIAN);
>   
> +    /* virtio-mmio */
> +    for (i = 0; i < XIANGSHAN_KMH_VIRTIO_COUNT; i++) {
> +        DeviceState *vdev = qdev_new(TYPE_VIRTIO_MMIO);
> +        SysBusDevice *sbd = SYS_BUS_DEVICE(vdev);
> +
> +        qdev_prop_set_bit(vdev, "force-legacy", false);
> +        sysbus_realize_and_unref(sbd, &error_fatal);
> +        sysbus_connect_irq(sbd, 0,
> +                           qdev_get_gpio_in(s->irqchip,
> +                           XIANGSHAN_KMH_VIRTIO_IRQ_BASE + i));
> +        sysbus_mmio_map(sbd, 0,
> +                        memmap[XIANGSHAN_KMH_VIRTIO].base +
> +                        i * XIANGSHAN_KMH_VIRTIO_SIZE);
> +    }
> +
>       /* CLINT */
>       riscv_aclint_swi_create(system_memory,
>                               memmap[XIANGSHAN_KMH_CLINT].base,
> diff --git a/include/hw/riscv/xiangshan_kmh.h b/include/hw/riscv/xiangshan_kmh.h
> index 5a5af93dff..e8918c0435 100644
> --- a/include/hw/riscv/xiangshan_kmh.h
> +++ b/include/hw/riscv/xiangshan_kmh.h
> @@ -49,13 +49,19 @@ enum {
>       XIANGSHAN_KMH_APLIC_S,
>       XIANGSHAN_KMH_IMSIC_M,
>       XIANGSHAN_KMH_IMSIC_S,
> +    XIANGSHAN_KMH_VIRTIO,
>       XIANGSHAN_KMH_DRAM,
>   };
>   
>   enum {
>       XIANGSHAN_KMH_UART0_IRQ = 10,
> +    XIANGSHAN_KMH_VIRTIO_IRQ_BASE = 20,
>   };
>   
> +/* virtio-mmio: 8 slots, 0x200 bytes each */
> +#define XIANGSHAN_KMH_VIRTIO_COUNT 8
> +#define XIANGSHAN_KMH_VIRTIO_SIZE  0x200
> +
>   /* Indicating Timebase-freq (1MHZ) */
>   #define XIANGSHAN_KMH_CLINT_TIMEBASE_FREQ 1000000
>   


