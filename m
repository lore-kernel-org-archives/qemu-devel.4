Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F249606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=XK7xFeGX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uAPh+A4a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgBjv-0007fw-Ia; Tue, 22 Dec 2026 21:06:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xgBju-0007fd-AX
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 21:06:02 -0500
Received: from fout-a5-smtp.messagingengine.com ([103.168.172.148])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xgBjr-0007sw-Nb
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 21:06:02 -0500
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
 by mailfout.phl.internal (Postfix) with ESMTP id BEBD6EC0442
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 21:05:56 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-02.internal (MEProxy); Tue, 22 Dec 2026 21:05:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1797991556; x=1798077956; bh=PcChgCZpjpcMqz1wfqe1HsKmI5zzVN6j
 et5yKYkwD+s=; b=XK7xFeGXVUjN46AwR3GBM9I0XphZFNaTdmQmr6wo5EaLu6em
 iLn8YmphxABoL6/eBbISDpen44/DvS8Fj80ka35tBPNMm+QRyyWdSMKkjSA5pvQR
 tQFa3/pWLg7TOMRnDv2Z+w/Qb3j/QL4vVt4DcjGEPNsjmUj30CvTXmQPiWdaIiqc
 /Yz1zcUUBhXUaau6AuwhbJguiY//8xO3m7Ce0Y6/J+IwftiGKzAOgR+sEN67o/rp
 KAPFJo6V3Dd5lmzaGPnJc2vd3nqtZNTZXVRZYbA2sbsbUPgOu75RyDIM4ZFCxxG5
 aIcCt+bzR8O51dNTNOCPT4+ew3tKqu625xgCGA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797991556; x=
 1798077956; bh=PcChgCZpjpcMqz1wfqe1HsKmI5zzVN6jet5yKYkwD+s=; b=u
 APh+A4a7ZLogZ1roNhP4tjd9t11mRIKMFSDuXsMaTOuBONmGqFz1/IIXmGQ+enDw
 6s6t8HDiXOZ3/QtTH/4S3M7zd3rPcCPeWcTmRzmSXpOe1NymLm3JMdceE//dF38/
 2uRY9hsdl81oGJUYnsTXTQEhPxaO+a/9D/RgdvFKwpjWZ0T7S3+XG3qsmUwjVgS0
 Q+nw6h452cffOGo6u5vC/ClUDOzNA8dywGP2fvrn7MWT6YbE5VNWQg0bFJMPUOLL
 GfKWWPjvf0gw9wRBT1azKWt9tICXQQYpjyOdZlu+KUrQSZf4blFe589+1Ddi8DaJ
 gyxFVKX05zP/OvW4tJPIg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797991556; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:RoM3AZUHZxsM5CJvNjpJX3L3LjGrqGcAzCmPJglgWK6IvN+
 xsHFPVZnzk+O92GZurIaNBe14pu3eDt7tGKZE8fWuQjE7haG6os1jYsSvyOFhJUB
 IablMpzN5WP/eyQ9Jx5RUs5Jy4W/CQSaWhWLU55D4Lpw0vKlD+nTmyE6coP9fR0F
 J4iqEC8rIshNYOvNdNp9rsR9Wrcr5/h8R2tLlcWcb+ABm+Ls2MslAhnzaORVUcCx
 pLWQsQ2WDNfQ6d5axN3aj9HSpOvYI8ARSsDsy70i5JdscCh7efSba923cQHblxWS
 d34WBdGbbgU6+VwcGwM6mZ1PE49bfB5SKa1ChVA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:FMkBC7shCGh3wjbBnofq+aW/dPMfaabg2evNz1TgUSs=:PcChgCZpjpcMqz1wfqe1HsKmI5zzVN6jet5yKYkwD+s=;
X-ME-Sender: <xms:gywraym1H5GWcruneY1tnrnA0mWIktGgElATlNvXTdsBm7ZMFk8UXA>
 <xme:gywrawvfO_IID9nqn_DbDzRfWIAygG-hX5_w1WSxc5dcuV7Qp5NCec8raFpIwmX4S
 EkogbpzMLK3JVTruJ_pvGyllz7SuLKl7gVIpaUfJUq1_6vfoX-YO9wh1w>
X-ME-Received: <xmr:gywra49sGLn-8CRre_o03UQ8PBo_oRwZgOFLCrkf2M7kTbdlDeK3IlySzSyuq-H0hsjJf2BDLc8F3EI27__SeA743yQ>
X-ME-Proxy-Cause: dmFkZTFK5ZfijwHPkmMgCBfdUTNZO1iKmCBYUjYnxUfIiZYgCCm59VbmhAYIMkmT+0CRzh
 4wmtyJjdB++Kis2IanUn1aC0m9ACzkEFbAyyRUdhDA5367+Z/8ajYyI8Sc2W5kL5jho/Ic
 XQcx3pw0H30L5LAuPPUeLvwUDTRPcBTMtBecfMKumIW+X5+E9wRwRONXs5NZqwBGnve2QO
 /6fwne4pJk1UJoVlSI+QDSzeq0v9xkLHuAeRJEQTuLP3YIzBD3AQATDAi+foVXxWgA8kc9
 wfaZT9TRCgJuMPrK031hXE1lsyMGeLu439pQBJYxwCBXAJeiJZHLCmcQzFYRREu9HtfHhR
 +IzOzdRq6B7g1LZfRwVMf44xC9p0vIm9lEgcbUeMsXQ7ya2tkC3OjaNpmQsJxRmQF+8Fpp
 AhV/01Jfp7oAzV5KIjGTul81hbEA/9KRttn++xh/ZlttOZiytH55TWS8UvtJEsxgBliTzT
 3uurvlH2LRxnc+FIjcnIWmgqM3YClf/En/WaCluSxDHehilw3kMcwG9Kp/gFRkiu4engKN
 BgDVBYEDvibfslm/uJmFdHsYktDaeMWFUOiQJYhAVNjq9H5VAe+OGaehF3yB8h7c4hyA4M
 GX1b81af/kx5iuYwynkjU5+PT4hRlpWi89XpAsNMg0rYMbelNmrYceZwWftw
X-ME-Proxy: <xmx:gywrayPdY1zyDA-XGmUSrAcmElbkYH-H8T_x1ZCKYvlPuUrvtv-z0w>
 <xmx:gywra-FWjHprLonQAHy8FzmZeSarqm6kO20M2KPSg5EUGvnrhyHJTQ>
 <xmx:gywra4R9N33EpMvRuS3aCbCkdnMbDSFaihnbbBr2VJg49m0glOJmbA>
 <xmx:gywraztRTq-dfea3xCCE4QV2ZCZt4TPnKrgldPf2d0MfmwKYr3dlsw>
 <xmx:hCwra4qZn11TSBmSdRWM0WcdX4Fx_vIrhXRtaR6cUmA2JMwT2peyKu4Q>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 21:05:53 -0500 (EST)
Message-ID: <bdbfc92536cb302de6387342e002e3db6339fe2b.camel@alistair23.me>
Subject: Re: [PULL 00/91] riscv-to-apply queue
From: Alistair <alistair@alistair23.me>
To: Michael Tokarev <mjt@tls.msk.ru>, alistair23@gmail.com, 
 qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>, QEMU Stable
 <qemu-stable@nongnu.org>
Date: Wed, 23 Dec 2026 12:05:51 +1000
In-Reply-To: <b4848d71-6d42-4a98-a6ec-f8503899ff85@tls.msk.ru>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
 <b4848d71-6d42-4a98-a6ec-f8503899ff85@tls.msk.ru>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=103.168.172.148;
 envelope-from=alistair@alistair23.me; helo=fout-a5-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-22 at 15:37 +0300, Michael Tokarev wrote:
> On 12/22/26 03:49, alistair23@gmail.com=C2=A0wrote:
>=20
> > RISC-V PR for 12
> >=20
> > * Honor MSI vector masksin IOMMU
> > * Use improve performance of vsetivli exits
> > * Handle SBI console backend failures
> > * Fix Xilinx AXI DMA and Ethernet
> > * Add SBI STA register sync and migration support
> > * Describe only the PLIC contexts that exist
> > * Add in-kernel irqchips save and restore function support
> > * Boot the K230 from qemu-machine-images
> > * Translate MSI addresses through the IOMMU
> > * Save ELP in MPELP for NMIE=3D0 exceptions
> > * Apply pointer masking to SSPUSH/SSPOPCHK
> > * Report WRS.NTO opcode in tval on illegal instruction
> > * AIA mode is an uint32_t
> > * riscv-server-ref refinements
> > * Make mstatush.MPELP writable
> > * Change mstatus bits to read-only based on modes
> > * Fix hideleg write masks
> > * Raise access fault for Zicbom MMIO-like accesses
> > * Fix msicfgaddrH in split mode
> > * Keep cycle overflow deadlines in virtual nanoseconds
> > * A large collection of Gitlab issue fixes
> > * Add the RCPU to Tenstorrent Atlantis
> > * Limit SBI DBCN transfers to 4 KiB
> > * Only save vmstate_debug when TCG is enabled
> > * Preserve interrupt-pending state under qtest
> > * Add SiFive S7-AD CPU model
> > * Add K230 DWC SSI Standard PIO support
> > * Reject shadow-stack accesses in Bare mode
> > * Improve performance of vsetvli
> > * Generate access fault if sc comparison fails
> > * Fix WPRI handling in mhpmevent CSRs
> > * Fix exception handling for SIREG2-SIREG6 accesses
>=20
> =C2=A0From this large patch set, with a lot of fixes all over, only
>=20
> =C2=A0 88/91 target/riscv: Generate access fault if sc comparison fails
>=20
> is Cc'ed to qemu-stable.=C2=A0 Are the other fixes not worh picking up,
> or not needed, for the stable qemu series (10.0.x, 11.1.x, 11.2.x)?

Anything with a `Fixes` tag should also be back ported to any series
that has the original commit.

Alistair

>=20
> Thanks,
>=20
> /mjt
>=20
> > ----------------------------------------------------------------
> > Alistair Francis (2):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: Generate access faul=
t if sc comparison fails
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 tests/tcg/riscv64: Add a sc.w and =
lr.w test case
> >=20
> > BillXiang (1):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/intc/aplic: Fix msicfgaddrH in =
split mode
> >=20
> > Chao Liu (2):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 tests/functional/riscv64: boot K23=
0 from qemu-machine-images
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 docs/system/riscv: simplify the K2=
30 U-Boot boot flow
> >=20
> > Christian S. Lima (2):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: change mstatus bits =
for read-only if S or U
> > unsupported
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: make mstatus.SPELP r=
ead-only when S-mode is
> > not present
> >=20
> > Daniel Henrique Barboza (35):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/riscv: allow machines to set 'h=
pm-counters' for riscv-
> > iommu-sys
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/riscv: make UART FDT helper con=
sider baud rate
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/riscv/server_platform_ref: fix =
UART baud rate
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/riscv/virt.c: fix base baud in =
serial_mm_init()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 MAINTAINERS: add contact for the R=
ISC-V server-ref machine
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: make mstatush.MPELP =
writable
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: fix hideleg write ma=
sks
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: make pmpcfg R=3D0|W=
=3D1 bit combo reserved
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv/tcg/op_helper: avoid =
env_archcpu() to access
> > cbom_blocksize
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: do not write SXL < U=
XL
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: avoid amocas.* x0 cl=
obbering
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv/tcg/csr: filter bits =
when r/w HVIP(H)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: fix hedeleg writable=
 mask
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: clear hgatp bits fro=
m write mask
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: allow hvip.VSTIP wri=
tes when (m|h)envcfg.STCE
> > is set
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: allow zicbo insns to=
 run without RVS
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: filter out reserved =
(m|h)envcfg.CBIE value
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: sanitize mnstatus.MN=
PP field
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: do not write RVG in =
misa CSR
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: do not clear mstatus=
h after mstatus write
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: clear mstatus.MIE if=
 mstatush.MDT is set
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv/tcg/pmp.c: remove no-=
op in mseccfg_csr_write()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv/tcg: refactor mseccfg=
_csr_write()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv/tcg/csr.c: add mseccf=
gh CSR
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv/csr.c: make htinst wr=
itable
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: do not write hstatus=
 WPRI bits
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv/pmp.c: move pmpaddr r=
ead masking to
> > pmpaddr_csr_read()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv/tcg/pmp.c: mask WARL =
zero bits in
> > pmpaddr_csr_write()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: remove fault_pte_add=
r from
> > get_physical_address()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: check excp_cause bef=
ore using env-
> > >guest_phys_fault_addr
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv/tcg/cpu_helper.c: set=
 write_gva for
> > EXCP_BREAKPOINT
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv/tcg: use 'write_gva' =
to write mstatus.GVA
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv/tcg: do not change hs=
tatus/htinval/htinst in
> > VS-mode traps
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv/tcg: check HENVCFG_(A=
DUE|PBMTE) for HLV and
> > friends
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: accept zfh and zvfh =
for fli.h
> >=20
> > Dmitry Kokorev (2):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: fix WPRI handling in=
 mhpmevent CSRs
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: fix exception handli=
ng for SIREG2-SIREG6
> > accesses
> >=20
> > Gary Zancanelli (1):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: Add SiFive S7-AD CPU=
 model
> >=20
> > Heinrich Schuchardt (1):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv/kvm: aia mode is an u=
int32_t
> >=20
> > Jay Chang (6):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/dma/xilinx_axidma: Support 64-b=
it descriptor addressing
> > in stream processing
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/dma/xilinx_axidma: Add 64-bit M=
MIO access support
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/dma/xilinx_axidma: Fix DMASR re=
gister handling
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/dma/xilinx_axidma: Reset both c=
hannels on DMACR_RESET
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/dma/xilinx_axidma: Don't start =
transfer on TAILDESC write
> > when halted
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/net/xilinx_axienet: Fix packet =
double-buffering issue
> >=20
> > Kangjie Huang (3):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/ssi: Add Synopsys DWC SSI stand=
ard PIO controller
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/riscv/k230: Instantiate DWC SSI=
 controllers and route
> > IRQs to PLIC
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/riscv/k230: Attach a standard S=
PI NOR flash
> >=20
> > Philippe Mathieu-Daud=C3=A9 (1):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: Keep cycle overflow =
deadlines in virtual
> > nanoseconds
> >=20
> > Portia Stephens (8):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/riscv/atlantis: Update fdt func=
tions to take generic
> > parameters
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/riscv/atlantis: Move Ascalon in=
to cluster struct
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/riscv/atlantis: Store Ascalon m=
emory in cluster struct
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/riscv/atlantis: Create CPU clus=
ter for Atlantis cpus
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: Add Tenstorrent Real=
-time CPU
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/riscv/atlantis: Add the RCPU to=
 the Atlantis SoC
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 tests/functional/riscv64: Add RCPU=
 to tt-atlantis tests
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 docs/atlantis: Update Atlantis doc=
umentation to include the
> > RCPU
> >=20
> > Ralf Ramsauer (4):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: add riscv_cpu_has_su=
pervisor_mode()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/riscv/virt: only describe PLIC =
contexts that exist
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/riscv/sifive_u: derive PLIC con=
texts from the harts
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/riscv: share the PLIC interrupt=
 cells between boards
> >=20
> > Rishab Pradeep (2):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: Factor out pointer-m=
asking address adjustment
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: Apply pointer maskin=
g to SSPUSH/SSPOPCHK
> > addresses
> >=20
> > Tan Chi (1):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv/kvm: Translate MSI ad=
dresses through the IOMMU
> >=20
> > WX Chen (2):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: Use gen_goto_tb() fo=
r vsetivli exits
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: use gen_goto_tb for =
vsetvli
> >=20
> > Wang Yechao (6):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv/kvm: Detect SBI STA e=
xtension support
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv/kvm: Sync SBI STA shm=
em registers with KVM
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: Add SBI STA state to=
 vmstate
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: Fix incorrect MMU_US=
ER_IDX value
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 include/qemu/bitops: Move BITS_TO_=
U64S to bitops.h
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: Only save vmstate_de=
bug when TCG is enabled
> >=20
> > Xuemei Liu (3):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv/kvm: create kvm_riscv=
_aia_access_reg
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/intc/riscv_aplic: Add in-kernel=
 aplic save and restore
> > function
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/intc/imsic: Add in-kernel imsic=
 save and restore function
> >=20
> > Zephyr Li (6):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/riscv/iommu-sys: honor MSI vect=
or masks
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv/kvm: Handle SBI conso=
le backend failures
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: save ELP in MPELP fo=
r NMIE=3D0 exceptions
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: report WRS.NTO opcod=
e in tval on illegal
> > instruction
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv/kvm: Limit SBI DBCN t=
ransfers to 4 KiB
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: Reject shadow-stack =
accesses in Bare mode
> >=20
> > ZhengXiang Qin (1):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: raise access fault f=
or Zicbom MMIO-like
> > accesses
> >=20
> > Zixin Wang (2):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target/riscv: preserve interrupt-p=
ending state under qtest
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 tests/qtest: add a RISC-V mip regr=
ession test

