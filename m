Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DFFF606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 19:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HBjIpGNB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UwbN2TM5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgRyl-0003Z2-Io; Wed, 23 Dec 2026 14:26:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgRxx-0002aA-8l
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 14:25:38 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgRxt-0000Z4-Pk
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 14:25:37 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNJM8mp3698243
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 19:25:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 iDhXekEhrTNtrbm3/SatzlHja2Mm8vwCPZz3i0O/dvc=; b=HBjIpGNBoaYrWopT
 OxIR96eebC8uuDJassA28/tSX9GsbC+Lu0gJ5HfS5edDwWNcvnG17tziKNn8+Lgk
 kZ8NVIhSsYwOeig5dZQS9MET6NdBBiJksa/PB1Kn7h4UWS5KCeU8X8Qf25pB30Oi
 8GsOXenBVjOXvW+7b32RPwE6XHImb+OGNtxIPSmmmjPcvVW+xy1YxReKS7u1VpCa
 6opnMYulFPUVk8oSAPb1ObcmQqNJoYXiXXaE9PqGNIbxUdyy1bWXx8vLigeqCcUh
 HZ7zcoVF2mdnFwQZGE5dYroKP663vJeYfZNGqL/LTycASdYHM39OpP/+pjMHUVsL
 VM3ZsA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9staaff-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 19:25:32 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-921161ab1a2so32535026d6.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 11:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798053932; x=1798658732; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=iDhXekEhrTNtrbm3/SatzlHja2Mm8vwCPZz3i0O/dvc=;
 b=UwbN2TM5eUsLYv3fUPhw8hFk2hEEsRDLYkou3Qpj4g3FfNvL0Z4qMNiCHzpnYXgHtb
 xIaeU/FqIb2RxHlKx5Z/jXjIDgG53mSKMopAM+7PwgWj0H+2MR93Qdidom5Gbk/1UXfv
 Ig99fuaKyNTfXnrmTSmDMlgbV0LDOGvN8mYR1RMLCt1vb4mwL31yUKsqGFehSUtFMxJ8
 UXIauF+DTsvX3LaLTRo8wyLJPzXDiY0uQLtr/8CC5b2hopNkQrriMEiZayrcCoy2QLaB
 DW5oAIx4BzrYWJlnPqQR6nCufZSFF1dlna7qVWIC0Ntcb3C5AHpZkmO7L1kgF4B7dSqn
 ORrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798053932; x=1798658732;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iDhXekEhrTNtrbm3/SatzlHja2Mm8vwCPZz3i0O/dvc=;
 b=xADqWhXTEeUUn1g83HFwqZSnQO80fnu0rU9FkP4v7Om0FipW8UBqZpFgnipiFWIxYw
 LdT2t6QmazrNlXg7U3493P8lEX2ZerbeE8ehRV+xivz1t0eY0AW3KR2+SuxNn0FEqc0a
 mYnLOorR9l5pGlPXDD16oEeDSUcdvu5aQktxSSOIYpxf/dCSnaMyoDvc64CU8Nt7bNRO
 DK5wbyVdDFIUvZk7GQ7oRS+7SIL/zAT5ECh7rOFzrtM5DFopBgwK7OUDJsv7BXC2d8wK
 sS1kIemHmP0k3FVwNif3h/fKSk14MwPT+fqgzhgQJO5DnjLry9zWvHI/+ZXgd6q2HgPN
 pucA==
X-Forwarded-Encrypted: i=1;
 AL+hErFemmmyYrYMqly30n5v184G5h942ZqDzhO9U90ubtZxktR/s5OTyRJHaHdvkhyIUgFgsFBDF29qKYl+@nongnu.org
X-Gm-Message-State: AB4q+uGShdJWbA76gjVNpdX7Dk21S7uSOAz8qcOdxrGnqVbHhBEB2uki
 jglaaW4wdj7qO2uDX8Jwsd5r0IoFGrtPxYSKHryE2cBwW+BIUsmsnJoLUW7eKoAbyA/8hssi8IG
 rVIWzfnT4C+7HOWetoGJDgDmHyn+ObGFPVzDNXCDw7M3DX6Ng+X7oCPoyMg==
X-Gm-Gg: AZFdTZd8PuhL5rdfqNu1OLEHd1hWulQj6Oh8EKrOHFn6AhZbIKJmyA9aAkxQiWQIXbL
 pjq8YNjd//2e9qiyVpXCi/9MXd/WC6EcAZk88rwTDKgXfLsxlweCbYCr3T77wQekH8ncK2ZfHhg
 XryDTSzEu75Wnf0xBxUrNg/+3lCD8QxwKRMIWAh3fkVQIFDx0t40a7H4GzKUrb72M41Txb09em6
 DXfXYqjIlCKrbqC4BFkIiAlSZXfDewu9ThoEkNc0vHGlP2v+Kk+XMZk4UYLE96hA5Dk0jvlK2qj
 iTwSe8H0HhUSCLZG6+a/eS1oCMqpA5YMZRweQeXuZmMLIu6C2NkUMRjsXm5LiUDliSdSbu4/ayh
 kG+3YdvM5nnVFUVFt25uczulqxyPufJV+/AWspHB0j0Nwa11L+FltkKts5vxSi9J5QbmY/AUDvr
 L/eAAqUJUxVZptavlzlIg8
X-Received: by 2002:a05:6214:3b82:b0:924:8550:c1a with SMTP id
 6a1803df08f44-9249d00f391mr128239196d6.16.1798053931807; 
 Wed, 23 Dec 2026 11:25:31 -0800 (PST)
X-Received: by 2002:a05:6214:3b82:b0:924:8550:c1a with SMTP id
 6a1803df08f44-9249d00f391mr128238776d6.16.1798053931275; 
 Wed, 23 Dec 2026 11:25:31 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9247e60325dsm104057856d6.28.2026.12.23.11.25.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 11:25:30 -0800 (PST)
Message-ID: <a05b105b-48b1-47e1-9856-7a0026079830@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:25:28 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 08/10] docs/system/riscv: document initial virt RPMI
 support
To: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
References: <20261113075906.715870-1-subrahmanya.lingappa@oss.qualcomm.com>
 <20261113075906.715870-9-subrahmanya.lingappa@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261113075906.715870-9-subrahmanya.lingappa@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NSBTYWx0ZWRfX6jXV/+TaLX8N
 oMaAnovvEMG+cBy2owWVtIWyk/P2C9l2O+F2+XmHpiVrZFTuy43rA7gAygm9pJDmU8m4zBB713g
 iV3JBKoKJYlKqvfKZe/ggajfuAyrhcI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NSBTYWx0ZWRfXwSAaoeIUZrZW
 +RWBFhtQFYTq75yCCWq5E9FoxtyN9zCOQobFIT65s7ZEm6gVNbzk6Bf12eiSYqXBPOkv2gSVJ41
 6S+HR3fi9m+ul+TahhJqFS303HwMydBhSLEra7jceFo1JFzC1ADtMs5fXvo2OpEFD2xCpowlH1b
 +v0rAf7INyf8U607EDvdRWEsTZI02WtLPwFsmGqUgdXM3urptkWJVHAGyqJ537Vx/yQ1L3jZTo2
 FnySFOPuf05iflUOstSYWZJk8kPB5FJMWz35jQZCeexiY1l8emubqHF3p31Q8OrECDxuI1DIRvt
 ZkUisXTqysJ67KQt0vmdM5z0q/I5/ZwHZRXHip/zjFSqHerb3w+77+ZViMVSAsMF5hXYJscklT6
 3hsFAuh5GWHLGHiGW5ns5q0E/wqXZ73e+g6f3QpWVAbWLqs9NRJH+RXRMZHTQE67KMKImSQCFDl
 z3x5dbEiqa8ymHTFbrw==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2c202c cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=NEAV23lmAAAA:8 a=V1jnuoLLAAAA:20 a=EUspDBNiAAAA:8 a=Hv8TkZZZzQ7BZsJAWgUA:9
 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: vjPvC7t2CF_Dl48_LQKFq7EzWiXTRWgO
X-Proofpoint-GUID: vjPvC7t2CF_Dl48_LQKFq7EzWiXTRWgO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230075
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



On 11/13/2026 4:59 AM, Subrahmanya Lingappa wrote:
> Document the opt-in virt RPMI transport and the initial HSM, system
> reset, and system suspend service groups.
> 
> Give a pinned OpenSBI source build and the thorough guest-test command.
> Kernel and rootfs use pinned downloadable assets unless overridden.
> Firmware still needs explicit provisioning; distinguish skipped tests
> from a completed guest validation run.
> 
> Signed-off-by: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   docs/system/riscv/virt.rst | 99 ++++++++++++++++++++++++++++++++++++++++++++++
>   1 file changed, 99 insertions(+)
> 
> diff --git a/docs/system/riscv/virt.rst b/docs/system/riscv/virt.rst
> index 3c87246891..5b48ca0ccb 100644
> --- a/docs/system/riscv/virt.rst
> +++ b/docs/system/riscv/virt.rst
> @@ -149,6 +149,105 @@ The following machine-specific options are supported:
>   
>     Enables the riscv-iommu-sys platform device. Defaults to 'off'.
>   
> +- rpmi=[on|off]
> +
> +  Enables the RISC-V RPMI shared-memory transport. This option defaults to
> +  "off", is TCG-only, and is available only when QEMU is built with librpmi
> +  support. This support targets the RISC-V Platform Management Interface
> +  (RPMI) Specification v1.0 Ratified (`RPMI v1.0 specification`_). The initial
> +  ``virt`` implementation exposes RPMI system reset, system suspend, and HSM
> +  service groups. System reset can request shutdown or cold reboot through
> +  RPMI. HSM uses the ``virt`` hart IDs and supports hart discovery, status,
> +  start, stop, and suspend commands. System suspend uses QEMU's suspend and
> +  wakeup path. Migration is currently blocked while RPMI transport and service
> +  VMState support is being designed.
> +
> +  The build dependency is provided by `librpmi`_. QEMU requires librpmi 1.0.0
> +  or newer. If the host distribution does not provide a librpmi development
> +  package, build and install it from the upstream source tree so that
> +  ``pkg-config`` can find ``librpmi.pc``:
> +
> +  .. code-block:: bash
> +
> +    $ git clone https://github.com/riscv-software-src/librpmi.git
> +    $ cd librpmi
> +    $ make
> +    $ make install I=/usr/local
> +    $ export PKG_CONFIG_PATH=/usr/local/lib/pkgconfig:$PKG_CONFIG_PATH
> +    $ pkg-config --modversion librpmi
> +
> +  The librpmi repository can also generate installable ``librpmi-dev`` Debian
> +  packages with ``make deb-pkg`` and ``librpmi-devel`` RPM packages with
> +  ``make rpm-pkg``. After installing librpmi, configure QEMU with
> +  ``--enable-librpmi`` or ``-Dlibrpmi=enabled``.
> +
> +.. _RPMI v1.0 specification: https://github.com/riscv-non-isa/riscv-rpmi/releases/download/v1.0/riscv-rpmi.pdf
> +.. _librpmi: https://github.com/riscv-software-src/librpmi
> +
> +RPMI qtest coverage
> +-------------------
> +
> +QEMU includes qtest coverage for the RPMI transport and the initial service
> +groups in ``tests/qtest/riscv-rpmi-test.c``. To run the qtest from a build
> +configured with librpmi support and the ``riscv64-softmmu`` target:
> +
> +.. code-block:: bash
> +
> +  $ meson test -C build qemu:qtest-riscv64/riscv-rpmi-test
> +
> +The qtest covers Base service discovery, System Reset, HSM, System Suspend,
> +negative transport cases, reset behavior, and migration blocking while RPMI
> +VMState support is being designed.
> +
> +RPMI firmware and guest smoke
> +-----------------------------
> +
> +A firmware-level RPMI smoke test can be run with OpenSBI, a Linux kernel, and a
> +RISC-V disk image:
> +
> +.. code-block:: bash
> +
> +  $ qemu-system-riscv64 \
> +      -machine virt,rpmi=on \
> +      -cpu rv64 -smp 4 -m 4G -nographic \
> +      -bios /path/to/fw_jump.bin \
> +      -kernel /path/to/Image \
> +      -append "root=/dev/vda rw console=ttyS0 earlycon=sbi" \
> +      -drive file=/path/to/rootfs.img,format=raw,if=virtio,snapshot=on
> +
> +The OpenSBI banner should report RPMI-backed HSM and system suspend support.
> +After the guest reaches a shell, normal guest reboot/poweroff commands exercise
> +the RPMI system reset path.
> +
> +The functional RPMI test requires an OpenSBI ``fw_jump.bin`` built with the
> +RPMI mailbox, HSM, reset and suspend drivers. For example, the following
> +upstream OpenSBI revision provides them:
> +
> +.. code-block:: bash
> +
> +  $ git clone https://github.com/riscv-software-src/opensbi.git
> +  $ git -C opensbi checkout 2aed4ec24f5d85312e528d2a40d7009800d55aeb
> +  $ make -C opensbi PLATFORM=generic CROSS_COMPILE=riscv64-linux-gnu-
> +  $ QEMU_TEST_RPMI_OPENSBI="$PWD/opensbi/build/platform/generic/firmware/fw_jump.bin" \
> +      meson test -C build --suite qemu:func-riscv64-thorough \
> +      qemu:func-riscv64-rpmi_virt
> +
> +Kernel and rootfs images use pinned downloadable TuxRun assets. Set
> +``QEMU_TEST_RPMI_KERNEL`` and ``QEMU_TEST_RPMI_ROOTFS`` to override them.
> +Firmware is not downloaded automatically; without
> +``QEMU_TEST_RPMI_OPENSBI`` the six guest tests skip. A validation run must
> +provide firmware and check that all six tests pass, not merely that Meson
> +exits successfully.
> +
> +RPMI device tree policy
> +-----------------------
> +
> +RPMI is currently described through FDT only; no ACPI representation is emitted
> +for the RPMI transport or service groups. The ``virt`` machine uses the
> +``riscv,rpmi-shmem-mbox`` shared-memory mailbox node plus sibling service nodes
> +with ``riscv,rpmi-*`` compatible strings. Each service node references the
> +mailbox with an ``mboxes`` property containing the RPMI service-group ID.
> +
>   Running Linux kernel
>   --------------------
>   
> 


