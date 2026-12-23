Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D48A606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MYGK+pOm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aTCvHMcV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgHwp-0007gK-7X; Wed, 23 Dec 2026 03:43:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgHwn-0007fz-JI
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 03:43:45 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgHwl-0000uC-Ay
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 03:43:45 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7pR7e1020734
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 08:43:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 gBTtyQgRnMJy+8u+LhXTy4kiIp26IDkNFNjQAPbrf7o=; b=MYGK+pOmaVu9I7yf
 Qx6lmgi+GrM/pz+8743JtitwxGi10vNAmndz5sdg+H8QRfHRnvOiev+Kef/c6hJ1
 iuxhAuUKpkoT+7RItx9e2OmJ6SDYlhIuuLSl4jbz7q60bcpH4Kl/QeT88AGCYLg5
 P4nIvFE8AK5swc89Xdfk+MMrCS8YoqUrOlxLEGyYhu1Y6YLOfiZHVHychWrsahRp
 tRDN/c77J+yy4lPIsuRSynqRH5XmoCmB1pFk0O2QdaQLN2f4Z3P6EUBMGS5SUlB5
 HrNxaehUAYWyOOmkSOyuRe7x7U4a6cOpLt9eZKHXkOqTJY89X3+aTG07l/xsWxxk
 wKAmoA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1rh76-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 08:43:39 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5608e3fc383so15086811cf.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 00:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798015419; x=1798620219; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gBTtyQgRnMJy+8u+LhXTy4kiIp26IDkNFNjQAPbrf7o=;
 b=aTCvHMcV/yjdplctKCyWd01DHs4/Lsp5WgWmFOMzjiqHR6VpEeWfN1WvU7ro/oVeWI
 V5eyGomvE6C4CWTVBGKZBGM238sCt83f11abPZTlMT9g8bVCJdDu5dGB7asFeQ92J54O
 iIBNmN72CBOTESYcxNHoBkpy8RZAukINWUVF+cy5IRIQ30avE/pnQ847T3nOZkJdx6lt
 X7RkUxdMQrnOtkSyv7kzdjovyIdyJo1fMhYzn0hWgoI15V5R81AzPhbGRmQfViigyfai
 /7rTMsXkYgroOn9RSBxZsMkUny08rjsuSUFrhegN6gtw2GrVbd+YEz5Qzptg6vnZCccj
 GcbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798015419; x=1798620219;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gBTtyQgRnMJy+8u+LhXTy4kiIp26IDkNFNjQAPbrf7o=;
 b=DKq+dNqiMBkBUNUMXufQXT1g1AXwE9kpphFnKqhLqbYgPzvIgRgHI04bPIsLBiy4Ay
 s13Rlq+lmvTLR/V563AlmtXDENaD9a7k9Gh6Vj/kgMrNHDf5H6vvJVf6tdeWlqENzyED
 tSv0KBevrDzkgtV0pZXOCCdDv5qSmWIUkHPbJkZsjtx63UkTdSri0l5QiEOO4IGSNTwt
 e2T4Njt50e1CrocviPZUiGdiqw/LfnFVnrMJjfQ1CDpgsZHcFko2eR97FYCspNk00+jk
 S0omoNVfXrvCo0xz4LrSQwBQtumIw2DHwhZkJmTB2fKgSiT2Fkz/9tUSe8wjffUYCjoK
 g1MQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHe+ALuVjt9Q+Hr97q82KjpHtaVCijYG71zc3xqv19grxb+sL9GEO4RhFk7gET8wfiqS9/tABeKdc0/@nongnu.org
X-Gm-Message-State: AB4q+uFnV7V0E8mgmtFFWbKO3pl3/+bLgPzzYu/IJ+w1qKpR+1557xbK
 24x0oxJ8xJowTUeFzq7eWEMCm7HfmhvcGT3DZ4LjFfHUYNqTgX/MYT4Qhk83TdoJNd18ADM58vD
 X0DR0F77olw5/Rg+djynGZyDYGc3lV5m3QIxbqfh9IxrY/Vu8kVrcWZVDwA==
X-Gm-Gg: AZFdTZcoE7nl2sTMDt2HxbA5H08yK5oMxWd7l9a0yPE4tiwkwBeIUZX1aaoUopW3W3z
 /k5WVCq3htTwjlWKRDF8JRlYU6/heBmf5ZGZSww7fNudYTp1YpK5dYAgyDqKlxoFKpRwZP/h5sV
 dgbwT5e4AlSQqKsuemWoZyxyPAMx1lqBQXX6+fCa3Um7fk6bL46rvNsXB99EUqK9PNVG4KY8sV/
 4oLk/8ytGffKmyW1DMzRgHYJaAOwviGYykEzaXdQ1zkbQCjEiwufV99sci6JnwdWUyKWgKrqJOW
 4fc+pKrHmCSkgG9NstThqrttFiTQ4RD6feoczU2CoauDi75WVantDJ0K44gilrLwGzxlwaONLcb
 kFNrT1+0iNdu3qyvYnEJIkj8E5i9egjbN8OlBwOG1Z5pXJytp12HUkMKNF7BYh4eqVZ4TdUPOtU
 o6CzDrsDWvsDipnQhgQg==
X-Received: by 2002:ac8:5996:0:b0:55e:636e:cd20 with SMTP id
 d75a77b69052e-5608f478684mr71954281cf.32.1798015418944; 
 Wed, 23 Dec 2026 00:43:38 -0800 (PST)
X-Received: by 2002:ac8:5996:0:b0:55e:636e:cd20 with SMTP id
 d75a77b69052e-5608f478684mr71954071cf.32.1798015418373; 
 Wed, 23 Dec 2026 00:43:38 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5608e253e1dsm42612691cf.5.2026.12.23.00.43.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 00:43:37 -0800 (PST)
Message-ID: <02641505-d57b-4619-bc94-9d85ad7d9f07@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 05:43:34 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] target/riscv: stopi reports an mvip interrupt that hideleg
 delegates to VS
To: =?UTF-8?B?5a2Z5a6H6Iiq?= <sunyuhang@bosc.ac.cn>,
 qemu-devel <qemu-devel@nongnu.org>, qemu-riscv <qemu-riscv@nongnu.org>
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <eed55f95-a354-4332-8336-6dc7c54e61af.sunyuhang@bosc.ac.cn>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <eed55f95-a354-4332-8336-6dc7c54e61af.sunyuhang@bosc.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 5CmXmxBEPIDLjDKUIhEGlQoYgM-PX95d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX4MprqBiVVRdl
 zCZKcDbSvTrh2yF1EkIwL+8j7UUFLZxlwJmwPe1SHcpxZmuwMJ48iwyP1ICrabB94NuK0Tq66KV
 YSUQRuPDVNwSai25XKJdEf50DyXL7JE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX+5a8nEvctOY9
 8Oj5gByPPvySeDZh9JtXL14kHYhJGZaWjMgQWcf16g+DTVOjjOcOcBCy5wxVrqMEZw6gkvNjvAo
 1FjvPblMc/Aam1sM9TTWcauKxWPYjIVbTiQ9dVmFeAOxZvRzVBF/AE+EnGoX+V/Ulizr0VQJoZb
 qdGHM2dKGH8PKFFOb/23TYHFdWd+07KL2gCGrnNc0uNp9UuCWXniZnFHaC9hGTWrF16tSwztv9U
 +i/vm3s5gdIiTZjYG9wPHrUdc9sPao/cNAdSV5glUmPf/GGDnhn2aZSB5yvtjaSo4EBj7KmlKv2
 kQivNkHCTCvJuX1u0RTZxobAM/5D8dDb+iH2fim87b1bSxP3H89WRHWEjLV82wRaFC5N9I/T1+y
 JSoEOwQy3cjnMtnfYUoIuRp9mtWDCiKkyk1aVBK2Gz8fCYZyvsTTTu8CNa8jLShAlS16z8OY3BC
 +hUrFeYzo/rp+dWZwTg==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2b89bb cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=p0WdMEafAAAA:8 a=ID6ng7r3AAAA:8 a=RhlBpjcdkrOjm7kghOAA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22 a=AkheI1RvQwOzcTXhi5f4:22
X-Proofpoint-GUID: 5CmXmxBEPIDLjDKUIhEGlQoYgM-PX95d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230032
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

The qemu-devel/qemu-riscv mailing lists are used for patches and general discussions.

Bug reports are managed via gitlab:

https://gitlab.com/qemu-project/qemu/-/work_items


More info can be found here:

https://www.qemu.org/contribute/report-a-bug/


Thanks,
Daniel

On 12/23/2026 5:13 AM, 孙宇航 wrote:
> Hello QEMU RISC-V maintainers,
> We would like to report a RISC-V AIA conformance issue reproduced with the
> attached self-checking bare-metal test program.
> Host environment:
>   - Operating system: Linux open07 6.17.0-23-generic (x86_64)
>   - QEMU flavor: qemu-system-riscv64
>   - QEMU version: 11.2.0 (release tag v11.2.0, commit 88504569ca0b866453260fbc01f7990bbbf40b47)
>   - sha256 of qemu-system-riscv64: 5d4d68820ab829d36910d5b5b4653b3b2761973e3bf64242347fec2a5815f4a9
>   - QEMU command line:
>   /nfs/home/sunyuhang/aia/.qemu/11.2.0/bin/qemu-system-riscv64 -machine virt,aia=aplic-imsic,aia-guests=1 -cpu rv64,h=true,smstateen=true -smp 2 -m 128M -display none -monitor none -serial stdio -bios none -kernel HART.19.elf
> Emulated/Virtualized environment:
>   - Operating system: none (bare-metal self-checking image, no guest OS)
>   - Architecture: RISC-V RV64, virt machine, TCG
> Description of problem:
> AIA v1.0 §5.4.2 (Supervisor top interrupt CSR, stopi): "The value of stopi is zero unless: (a) there is an interrupt that is both pending in sip and enabled in sie, or, if the H extension is implemented, both pending in hip and enabled in hie; and (b) the interrupt is not delegated to a less-privileged level (by hideleg, if the H extension is implemented)."
> The program makes identity 16 pending via mvien[16]=1 and mvip[16]=1 with mideleg[16]=0, then sets hideleg[16]=1 and reads stopi. QEMU returns IID=16 (0x100024); once delegated to VS, stopi must be zero.
> Expected: the program prints "HART.19: PASS" and exits with status 0.
> Observed on QEMU 11.2.0:
> fail: hideleg removes the supervisor candidate expected 0x0 got 0x100024
> HART.19: FAIL (1)
> Relevant QEMU 11.2.0 code:
> riscv_cpu_sirq_pending() at target/riscv/cpu.c:938-945 masks the mip-derived candidates with ~hideleg but does not mask the mvip-derived candidates (irqs_f).
> Steps to reproduce:
> 1. Attach/extract 01-sirq-hideleg.zip (contents under aia-repro/).
> 2. Run the QEMU command line above from the extracted aia-repro directory
>   (for a single-case test, replace prog.elf in the command with HART.19.elf).
> 3. Observe the serial transcript: the failing assertions print expected/got and
>   the case ends with "HART.19: FAIL (n)". A conforming implementation
>   prints "HART.19: PASS" and exits 0.
> Additional information:
>   - Attachment: 01-sirq-hideleg.zip (sha256 efb7c2389cd8354fa554c636abef18b9fe95824a34d858e3e2aca4eff068f546)
>   - Contents: start.s, link.ld, HART.19.s, HART.19.elf, HART.19.log, HART.19.md
>   - Full serial transcript: HART.19.log inside the attachment.
>   - This report was prepared with an automated RISC-V AIA conformance suite
>   (LLM-assisted); the reporter validated the reproduction and every claim
>   above by running the attached test program on the stated QEMU build.


