Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2F6606A31F
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=JhEqHq1P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTxS-0001mt-HP; Sat, 26 Dec 2026 10:45:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTwq-000112-92; Sat, 26 Dec 2026 10:44:45 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTwm-0002kW-Er; Sat, 26 Dec 2026 10:44:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299529; bh=RVBtNRkqAFRgsWH0L7nJaBBO8UI02/nSNJO7SfMWvLs=;
 h=From:To:Cc:Subject:Date;
 b=JhEqHq1PhgP+A8IDKSKLfHQnc+LqD3yWN35PBxznUxufYUYxdC74DjYCmx9IIwZNe
 xLQhxMPSSb6Vrz/ZZVOWRG1tm+9BOm6nPj8mj6NFRqhubvIKqxgkSv8S8GyocCwQoo
 S/t43SYcr+JHGs2PdP6J0skN4qO2px0ed+w3wl9VKEOsNh29VrLQ1A+cOq3kn1WBH9
 3wdQy87Q0h1+rj5wE/Fm1ehW+vHUvEpsYi9uAAWMZ0XEusQseYAt5Dg196lXocRT46
 YNsAfd5fJ7OPFT5kXMq4dm4XfPzWocMc5pS6qXlJLnaJvzLBYBhgjPzROQPyIO7vaa
 feXAjkCnUNH+A==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 522A01F63AD;
 Sat, 26 Dec 2026 18:38:49 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 4F9394802A8;
 Sat, 26 Dec 2026 18:38:49 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 49695107AC5; Sat, 26 Dec 2026 18:38:49 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org,
	Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 00/97] Patch Round-up for stable 11.1.5,
 freeze on 2026-12-26 (frozen)
Date: Sat, 26 Dec 2026 18:38:04 +0300
Message-ID: <qemu-stable-11.1.5-20261226183742@cover.tls.msk.ru>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following patches are queued for QEMU stable v11.1.5:

  https://gitlab.com/qemu-project/qemu/-/commits/staging-11.1

Patch freeze is 2026-12-26 (frozen), and the release is planned for 2026-12-28:

  https://wiki.qemu.org/Planning/11.1

Please respond here or CC qemu-stable@nongnu.org on any additional patches
you think should (or shouldn't) be included in the release.

The changes which are staging for inclusion, with the original commit hash
from master branch, are given below the bottom line.

Thanks!

/mjt

--------------------------------------
01* ac27a3d0af81 Chang S. Bae:
   i386/cpu: Remove AMX-TF32 CPUID bit from Diamond Rapids
02* b04f29e78cc2 Philippe Mathieu-Daudé:
   hw/sd/sdcard: Fix incoming migration of SPI mode cards
03* 93e8960718e5 Peter Maydell:
   hw/misc/mac_via: register VM change state handler once
04* 4c3e4cd88527 Peter Maydell:
   hw/nvram/spapr_nvram: register VM change state handler once
05* 1e5e440e9652 John Snow:
   python: fix license configuration
06* 556f52f5fb60 Cédric Le Goater:
   qemu-vmsr-helper: Actually drop privileges
07* 9f9b43838440 Cédric Le Goater:
   vfio/pci: Fix crash when BAR has zero size
08* a1fbdb9361f1 Oguzhan KAYNAK:
   vfio-user: block migration
09* 5a050f59c1b9 Frank Mehnert:
   target/arm: set the event register on a failed store-exclusive
10* 6345efb9f3fa Peter Maydell:
   block/qcow2: Detect corrupt images where first refcount block is empty
11* 3af4d0a0593d Peter Maydell:
   tests/qemu-iotest: Add test for qcow2 image with empty reftable
12* 462cfd7b7659 Kevin Wolf:
   block: Restore fast path for non-serialising requests
13* 37553c2db772 Peter Maydell:
   block/vhdx-log: Fix loop index type in vhdx_log_flush_desc()
14* 0bc215484d66 Julio Faracco:
   block/dmg-lzfse: reject truncated LZFSE decodes
15* c06e442945b8 Julio Faracco:
   tests/qemu-iotests: cover the dmg LZFSE truncated-decode fix
16* 2541bb7d28f0 David Woodhouse:
   hw/xen: Fix partial request header handling in emulated XenStore
17* e875866edf1a David Woodhouse:
   i386/xen: Don't resample GSI when per-vCPU upcall vector is in use
18* ae7b83833c50 David Woodhouse:
   i386/xen: Free Xen vCPU timers when a vCPU is destroyed
19* 1143191d55b2 David Woodhouse:
   hw/xen: Publish backend features before setting state to InitWait
20* c5b271d4a5e3 David Woodhouse:
   hw/i386/kvm/xen_gnttab: Fix error handling in xen_be_gnttab_map_refs()
21* 3956cee34f3a David Woodhouse:
   hw/xen: Validate grant copy segments against the page size
22* 41f4a4554a6e David Woodhouse:
   hw/i386/kvm/xen_evtchn: Validate PIRQ numbers in physdev operations
23* c8cf485ff6ab David Woodhouse:
   hw/i386/kvm/xen_evtchn: Fix off-by-one in do_remove_pci_vector()
24* 20233b744d3b David Woodhouse:
   i386/xen: Don't inject event on invalid port in qmp_xen_event_inject()
25* 17879693d815 David Woodhouse:
   hw/i386/kvm/xen_evtchn: Reuse existing backend port in find_be_port()
26* 7b365dc81dd5 David Woodhouse:
   hw/i386/kvm/xen: Don't leak gnttab handle on reset
27* 56456b0ef9c7 David Woodhouse:
   hw/i386/kvm/xen_xenstore: Apply offset before truncation in 
   xs_append_strings()
28* de0a9f21b45d David Woodhouse:
   hw/char/xen_console: Fix buffer trim when size exceeds twice the limit
29* 2d52226f8029 David Woodhouse:
   hw/9pfs/xen-9p-backend: Use validated snapshot for request iovecs
30* dcc10e504629 David Woodhouse:
   hw/9pfs/xen-9p-backend: Validate the request header size field
31* d9718fd3cfd3 David Woodhouse:
   hw/9pfs/xen-9p-backend: Validate frontend-supplied connect parameters
32* 795d5978b276 David Woodhouse:
   hw/9pfs/xen-9p-backend: Close event channel handle on disconnect
33* e8b434c8465b David Woodhouse:
   hw/net/xen_nic: Bound the TX and RX rings' producer index
34* bc1237db3472 David Woodhouse:
   hw/xen: Bound the rep count of PIO and MMIO ioreqs
35* 48dd923e01ab David Woodhouse:
   hw/i386/kvm/xen_evtchn: Allow unmapping an emulated MSI PIRQ
36* bd107c56027e Kirill A. Korinsky:
   target/hppa: Fix tcg_gen_goto_tb assertion
37* 36dcd51bbd87 Pierrick Bouvier:
   meson.build: windows-arm64 build fix, use _setjmpex instead of (removed) 
   __mingw_setjmp
38* 74581bbcea69 Daniel P. Berrangé:
   io: fix EOF check in websocket decoding code
39* 952c0f483bed Connor Kite:
   hw/virtio/vhost-shadow-virtqueue: clear ndescs after use
40* 427cee693e97 Manos Pitsidianakis:
   virtio-console: skip NUL terminator in port name
41* 96ac69c9e9d3 Andrew Nguyen:
   hw/net/vmxnet3: at least one TX queue and RX queue
42* 1ec51a500b4f Shubham Antil:
   hw/usb: reject a transfer whose direction contradicts its endpoint
43* e4724157f016 Nayeon Kim:
   hw/ufs: Complete rejected query requests with OCS SUCCESS
44* e5eb1cd333eb Marc-André Lureau:
   target/i386: report hyper-v crash info for KVM guests
45* 5b88a0279907 Philippe Mathieu-Daudé:
   net: Handle QIO_CHANNEL_ERR_BLOCK in net_stream_data_send()
46* 2f19344d0343 Peter Maydell:
   net: Don't assert when net_socket_send() hits EWOULDBLOCK
47* fb0331402b13 Dongwon Kim:
   usb-host: Reset device state before updating endpoints
48* b9231366aa6c Daniel P. Berrangé:
   tests/functional: update URL to rs6000 firmware
49* 3792ba5544f2 Tristan Madani:
   hw/display/g364fb: validate display window against VRAM size
50* a09e5b8b9df2 Tristan Madani:
   hw/display/sm501: validate framebuffer and cursor addresses against VRAM 
   size
51* 4001fd18de2d Tristan Madani:
   hw/display/tcx: validate blit source address against VRAM size
52* 49d5541cb0eb Tristan Madani:
   hw/display/artist: fix off-by-one in VRAM read bounds check
53* ac332a3c25cf Thomas Huth:
   hw/uefi: Fix double-free in build_trust_list_authvar() (CVE-2026-149289)
54* 7cc373428841 Matt Turner:
   target/hppa: Fix base modification of PA 2.0 prefetches
55* d204ae41d616 Matt Turner:
   tests/tcg/hppa: Test base modification of prefetches
56* d72dfa617986 Pierrick Bouvier:
   target/hexagon: report architecture name to gdbstub
57 d0dd2d6bdf54 Richard Henderson:
   target/arm: Clear elements of vertical element load first
58 e13d282a0cdf Xudong Zhang:
   target/arm: Move TLBI RIPAS2{, L}E1OS to tlbirange_reginfo[]
59 0c31dae54566 Xudong Zhang:
   target/arm: Implement Outer-Shareable Stage-2 IPA TLBI instructions
60 0ade090647b3 Khushit Shah:
   qtest/arm-cpu-features: Replace __builtin_clzll with clz64
61 9e648b83baa8 Mohamed Mediouni:
   hw/intc: gicv2m: disable KVM integration when not using KVM
62 49c20bb1d911 Xudong Zhang:
   hw/intc/arm_gicv3: enforce Non-secure WI on GICD_INMIR and GICR_INMIR0
63 ef6222ca5125 Xudong Zhang:
   hw/arm/armv7m: Register reset handler for all CPUs in armv7m_load_kernel
64 0a36735542e3 Wei Zhang:
   target/arm: Fix GCSPR_EL3 fieldoffset in gcs_reginfo
65 532074529c50 Xudong Zhang:
   hw/intc/arm_gicv3: Enforce RAZ/WI on Non-secure GICR_WAKER accesses when 
   DS=0
66 392df8488a9f Wei Zhang:
   hw/intc/arm_gic: Pass physical CPU id in gic_do_hyp_write()
67 8b425d56c819 Peter Maydell:
   util/qemu-timer: Add optional reentrancy guard to the timer API
68 967aea5313cb Peter Maydell:
   util/qemu-timer: Add MemReentrancyGuard to timer_{init, new}_full()
69 7fc3f1f9d576 Peter Maydell:
   util/qemu_timer: Add timer_new_ns_guarded()
70 b7664ea611a5 Peter Maydell:
   hw/net/pcnet: Use timer_new_ns_guarded()
71 2ed4b0cce9e9 Xudong Zhang:
   target/arm: Avoid 32-bit shift overflow in tlbi_aa64_get_range()
72 cf69195146d9 Xudong Zhang:
   hw/intc/arm_gic: Filter GICD_SGIR target CPUs by security group
73 c2d03ec6cbd4 Wei Zhang:
   hw/intc/arm_gicv3_redist: Fix LPI bounds check in gicv3_redist_mov_lpi()
74 8bd04290e0fd Xudong Zhang:
   hw/intc/arm_gicv3: Don't let NS Group 1 NMI override higher-priority 
   Secure interrupts
75 925a80318cd9 Dominic P:
   target/arm: Check element alignment for MVE VLD2/VLD4/VST2/VST4
76 9304830d56d0 Philippe Mathieu-Daudé:
   accel/tcg: Swap victim TLB full entries under the TLB lock
77 d871bfbf1255 Matt Turner:
   target/alpha: Record masked exceptions in FPCR for /S insns
78 6be71449b9f7 Artemii Mashanov:
   linux-user: honor dirfd for synthetic proc opens
79 f95dd84daebe Artemii Mashanov:
   linux-user/x86_64: fix modify_ldt ABI and lm handling
80 f7e0ee65b735 Alex Rønne Petersen:
   linux-user/mmap: reject writable MAP_SHARED_VALIDATE fragments
81 b5e782c2cb08 Alex Rønne Petersen:
   linux-user/mmap: fix MAP_SHARED_VALIDATE for guest page size != host page 
   size
82 cdd99513409c TAKANO Mitsuhiro:
   linux-user: allow a zero-length getrandom with a NULL buffer
83 fadeabfa7783 TAKANO Mitsuhiro:
   linux-user: report EFAULT for a NULL sysinfo/getitimer buffer
84 c49e2aa44a0e TAKANO Mitsuhiro:
   linux-user: return the timeout from getsockopt(SO_RCVTIMEO, SO_SNDTIMEO)
85 084b7ced1c0b TAKANO Mitsuhiro:
   linux-user: lock the whole filter in setsockopt(SO_ATTACH_FILTER)
86 01b2aaf181da TAKANO Mitsuhiro:
   linux-user: validate the filter in setsockopt(SO_ATTACH_FILTER)
87 4e464e0a52ec TAKANO Mitsuhiro:
   linux-user: lock msgsz bytes of the message in msgsnd
88 94c98460f942 TAKANO Mitsuhiro:
   linux-user: check the ifc_buf pointer in SIOCGIFCONF
89 e5be1f4f1dbf TAKANO Mitsuhiro:
   linux-user: reject a zero length after page rounding in mprotect
90 faeb2f0706dc TAKANO Mitsuhiro:
   linux-user: return EINVAL when mremap's new_size rounds to zero
91 e8950906e054 TAKANO Mitsuhiro:
   linux-user: check mremap's new_size against the host page size too
92 e7ac9cf0354b TAKANO Mitsuhiro:
   linux-user: do not write mtype when msgrcv fails
93 63f2c41d93f4 TAKANO Mitsuhiro:
   linux-user: add SEM_STAT_ANY, MSG_STAT_ANY and SHM_STAT_ANY
94 ca7b7030b377 TAKANO Mitsuhiro:
   linux-user: convert si_signo in target_to_host_siginfo()
95 5b583977bdf7 TAKANO Mitsuhiro:
   linux-user: align target_time64_t like a pair of longs
96 26886cf85c4e Eric Blake:
   nbd/server: Reject tls-authz without tls-creds
97 b444a702a898 Dax Kelson:
   ui/vnc: recover a job dropped by vnc_abort_display_jobs()

(commit(s) marked with * were in previous series and are not resent)

