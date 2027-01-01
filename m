Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59CE606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 13:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHZRgpV8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjcQs-0008HR-Nb; Fri, 01 Jan 2027 08:12:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuyan19981@gmail.com>)
 id 1xjcQm-00089f-4T
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 08:12:28 -0500
Received: from mail-lf1-x12a.google.com ([2a00:1450:4864:20::12a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wuyan19981@gmail.com>)
 id 1xjcQj-0007NB-PU
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 08:12:27 -0500
Received: by mail-lf1-x12a.google.com with SMTP id
 2adb3069b0e04-5c5aefeaecbso6280200e87.1
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 05:12:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798809144; cv=none;
 d=google.com; s=arc-20260327;
 b=j6xW7WSqNGog/YxMdPepo15WMyOthcrZdAxVOtuF0orlsX+nE/fsjBmo8O540P5rib
 OX+aWpB0iYHdOXYGdCJcCw3CBeJPaw6dRqB74qwzc1Uywz6q+vENtKCftELa3hqTyZq9
 mkwG8qbHzN8ZB6WGsGxaQ4lD00tWbTqyraXQ5+cnGmqtETlcC+FRmG/DMAp2f2eVM+Np
 9RoxtWXw6CQNGigh1TgzPVby0pAYDWvVgPulYqzwd32WbkvS2IReT65THPgqaY7L3pXZ
 rh4nKRo0GXKfrHhr0m/o85xDZ/IsTUhOpJ/e7Z0wiTXGEFyrHMgEz4eIZko3u2sOo6fu
 fl4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=9ymKaHFLnTqz6JoEEqqahCjtTuO+/d+uQ+XfMeTCCy8=;
 fh=mVBMOyse1NA3e9MnaR7Qjxmhn8kReaiwvU6a9qand1s=;
 b=jE0lENx2iiIQht8Zb/DWrQL6wfK+/qWcGcdFxZlpJkLVLSbKvaoQ9kUg0G4Zg+tPyF
 bykOPSTWvcbZFZ0z/QwEaVdw7yvUjv5q8RhQTPhnkRrqFz3gAiXlSP+S6QEov2pVT5RI
 8w4J7Y914KcC/rtmNMPy751asF7f/NC9ROGsr3HcjLJjM9eNlnLdPm7XlRyngXqOPkpt
 G4fpuzrdz8hSBs4bh3Qq9TRvLugOF/kKMtBDE30YbWlAVxPTJvIdBNgVRaQnDMkk99h/
 VDBOVmmjQ9Yh2fk9vCmw0ywBupU+kfS1k5ABsqWT4MGv0csXJ5kk+6SCpQubZKRG68Sg
 YhKA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798809144; x=1799413944; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9ymKaHFLnTqz6JoEEqqahCjtTuO+/d+uQ+XfMeTCCy8=;
 b=GHZRgpV8XwBRAK46CaiwbTcF07bsd2zJbAb+s05srzyQDqYlV6HBLSijXj7fbhfcRW
 qDeUwzKTB9v86qrAi/9dRldyeaXlP6lh2ZxvVdcoSWEOlyYwqfrSm3I2U84WjonbX2g+
 eAd43ZMYSFBXGzz/WnFLbeuzPIQrm2sKd0aSKnjveiQQap59Ma8iisemrK55agCl+ydJ
 nUIXoK0E2x1coBaE3rvpo9Bemw2l1/Yp1XiC9PYmcQFZB/rXmMfeeo5dlaVZ0YnO3m8B
 cU1lDg/+WX3Vb5NGsZVDeyLJggnI5ZbvUscMmJuWqXT1paIVLev7bY/egpfSyjDUFK2f
 d+bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798809144; x=1799413944;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9ymKaHFLnTqz6JoEEqqahCjtTuO+/d+uQ+XfMeTCCy8=;
 b=oh7msz+KWev/pjdX7GhezwpbRos8ciYCobNPbevinTWAHc3VOJSKHbt0K64oljyZlO
 Y6QdyzKAVBlp3hZSkbWrNP5a6YHuMNwkTgpaP2VNieFTYqT7dH0dE/YvRn2PJ6XhSGxD
 3G4FEvlvssqG4LRkv2/2L44v8YA+2l5qSuaTy4BQy4E+zulKBddeYVxkU475e6cR8bz6
 HBgGcZC+qcR805d0lxJrne5jn+XJXGieIJF2oNj25SlSBCpzwlRKjCboH+qAC2wmhHwb
 0NhYFqDyb8NgZtwGsyL1cmJSB/6ZjDRIpRo31ijfBdKtB/xZpWtvvjFVEkYy87BWZLkx
 k87g==
X-Gm-Message-State: AB4q+uFtdPwwNIdxpuMZVBNJQvD5W+5T5lNRuZYpYrH33egcn3KnkNVt
 +I/ZpSC81caftyBnnKQfZHmU0F63CmiEk1Rsv5dPzoK6hYBmMmqn38VyRTkB9Yp2xKWsxq7/2qb
 p5tFrsBNTlPKKYvtHeRded7DA3g/r+x/xixwv73E6FBiO
X-Gm-Gg: AZFdTZev2ZYDQMXACkRrVmiKsU3Kjkw5pnIYJIQYbq3raxghxVKxeg9xqwb8SC4O3cA
 KeczprpwQThFYnOGjDaBVctaBx/sy9vFc6rEDdfbv2kZPSAMXjT5wek/z5YMSmIT+Qb5lhlgzCA
 WX7wi2PC4DAHJGOCBpP6O7dFqVPrZn+k8qlU8XbadcLm3g4NJUk0J65+6ObEYYiPJHHq1rpWVJU
 rdY+GomNMLpVQD5CJNha8cn+RZjxR8268JpEQ7Vm8jtfLYJkn2bmeziJgWig96fFZldb4IuPln7
 4Jxkpo8fDCdH8eIycvHc5rIkydqMlfGXAhZH6zZkkYSSS//7dUXTBiopfkSO2fMp6RXUb8tKza0
 PG4spl9ejcF0+KH3aMznZuQ4xe84XHkRK+qtVZaJueOoI++ZBB9mr9w1syZDai7uizCyis+hb2y
 KE9i/+I2QoLk+D0JjFWm9aVpIsMmnZCw/il2ba9w==
X-Received: by 2002:a05:6512:3d07:b0:5c1:5d1b:9142 with SMTP id
 2adb3069b0e04-5c5a3cfecf2mr7324018e87.13.1798809143083; Fri, 01 Jan 2027
 05:12:23 -0800 (PST)
Received: from 450283536596 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 08:12:21 -0500
From: Tenghu Zhang <wuyan19981@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 1 Jan 2027 08:12:21 -0500
X-Gm-Features: Aa3M54prOi6PQ56ted97_1jyy290l_uWW-9lb9hTS6x7Py1I6trUBCBZqV5RG0o
Message-ID: <CANYdAaLFu5xA7-97shpTkd3TroqrQqEqakpEDSFEYf1q3oNa+w@mail.gmail.com>
Subject: [BUG] icount record/replay broken on master for -smp 1 (regression
 from 16ad9788b5)
To: qemu-devel@nongnu.org
Cc: pavel.dovgaluk@ispras.ru, pbonzini@redhat.com
Content-Type: multipart/alternative; boundary="000000000000fe0840066401e3cd"
Received-SPF: pass client-ip=2a00:1450:4864:20::12a;
 envelope-from=wuyan19981@gmail.com; helo=mail-lf1-x12a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=0.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000fe0840066401e3cd
Content-Type: text/plain; charset="UTF-8"

Record/replay with -icount on a single vCPU is broken on current master: a
record log made by the same binary cannot be replayed.

Reproducer. Guest: Alpine vmlinuz-virt 6.6.134-0-virt (no initramfs, no
disk; the kernel panics on root=/dev/null).

KERNEL=vmlinuz-virt
QEMU=./build/qemu-system-x86_64
APPEND="console=ttyS0 panic=-1 nokaslr random.trust_cpu=off clocksource=tsc
nowatchdog root=/dev/null"
BASE="-machine pc -accel tcg,thread=single -smp 1 -m 512 -display none
-no-reboot -nodefaults -monitor none -rtc base=2000-01-01T00:00:00 -kernel
$KERNEL -cpu qemu64,-rdrand,-rdseed -net none -append $APPEND"

$QEMU $BASE -icount shift=8,sleep=off,align=off,rr=record,rrfile=r.rr
-serial file:rec.log
$QEMU $BASE -icount shift=8,sleep=off,align=off,rr=replay,rrfile=r.rr
-serial file:rep.log

Record exits 0. Replay aborts:

qemu-system-x86_64: Missing character write event in the replay log (insn
total 628827836/4 left, event 22554 is EVENT_INSTRUCTION)

This is master a8576ec53c3204c6335270e7b71270da272bf56a (30 Dec 2026),
built for x86_64-softmmu on Linux x86_64, gcc 13.3.0. v8.2.2 replays the
same pair bit-for-bit.

The failure point is deterministic and independent of the guest user space:

   - no initrd, kernel panic (root=/dev/null): insn total 628827836/4 left
   - a 3-line static /init (write(1,"A",1) loop + reboot): 628791267/4 left
   - the original record->replay test probe (static Go init): 628794198/4
   left

identical across repeated runs. It also reproduces with -serial null and
without sleep=off,align=off.

Bisect. The regression comes from:

16ad9788b5368fb4aded10d1f050316ea6df9989 system/replay: Restrict icount to
system emulation

(v8.2.2 predates it; v9.1.0, v9.2.0 and master all fail; 16ad9788b5^
replays fine, 16ad9788b5 fails.)

Root cause. That commit added an !icount_enabled() shortcut to REPLAY_CLOCK
and REPLAY_CLOCK_LOCKED in include/sysemu/replay.h:

#define REPLAY_CLOCK(clock, value)
!icount_enabled() ? (value) :
(replay_mode == REPLAY_MODE_PLAY
? replay_read_clock((clock), icount_get_raw())
: replay_mode == REPLAY_MODE_RECORD
? replay_save_clock((clock), (value), icount_get_raw())
: (value))

replay_configure() is called early in qemu_init() (system/vl.c:3677) and
sets replay_mode (replay_enable()), while icount_configure() only runs
later (via do_configure_icount, system/vl.c:2342). Any clock query in
between sees replay_mode == REPLAY_MODE_RECORD/PLAY but icount_enabled() ==
false, takes the (value) branch and returns the host clock instead of the
logged value - the record and replay runs then observe different time and
the guest diverges (the serial event mismatch above).

Verification of the cause. Checking out 16ad9788b5 and deleting just the
two !icount_enabled() ? (value) : lines from include/sysemu/replay.h
(restoring the macro's pre-commit form) makes the record->replay pair above
exit 0 again.

Suggested fix. Do not gate REPLAY_CLOCK / REPLAY_CLOCK_LOCKED on
icount_enabled() when replay_mode != REPLAY_MODE_NONE (either revert that
part of 16ad9788b5 or configure icount before replay_configure()).

Regards,
Tenghu Zhang

*Best,*
*Tenghu*

--000000000000fe0840066401e3cd
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable


<html><head><meta charset=3D"utf-8"></head><body>
<p>Record/replay with -icount on a single vCPU is broken on current master:=
 a record log made by the same binary cannot be replayed.</p>
<p>Reproducer. Guest: Alpine vmlinuz-virt 6.6.134-0-virt (no initramfs, no =
disk; the kernel panics on root=3D/dev/null).</p>
<p>KERNEL=3Dvmlinuz-virt<br>QEMU=3D./build/qemu-system-x86_64<br>APPEND=3D&=
quot;console=3DttyS0 panic=3D-1 nokaslr random.trust_cpu=3Doff clocksource=
=3Dtsc nowatchdog root=3D/dev/null&quot;<br>BASE=3D&quot;-machine pc -accel=
 tcg,thread=3Dsingle -smp 1 -m 512 -display none -no-reboot -nodefaults -mo=
nitor none -rtc base=3D2000-01-01T00:00:00 -kernel $KERNEL -cpu qemu64,-rdr=
and,-rdseed -net none -append $APPEND&quot;</p>
<p>$QEMU $BASE -icount shift=3D8,sleep=3Doff,align=3Doff,rr=3Drecord,rrfile=
=3Dr.rr -serial file:rec.log<br>$QEMU $BASE -icount shift=3D8,sleep=3Doff,a=
lign=3Doff,rr=3Dreplay,rrfile=3Dr.rr -serial file:rep.log</p>
<p>Record exits 0. Replay aborts:</p>
<p>qemu-system-x86_64: Missing character write event in the replay log (ins=
n total 628827836/4 left, event 22554 is EVENT_INSTRUCTION)</p>
<p>This is master a8576ec53c3204c6335270e7b71270da272bf56a (30 Dec 2026), b=
uilt for x86_64-softmmu on Linux x86_64, gcc 13.3.0. v8.2.2 replays the sam=
e pair bit-for-bit.</p>
<p>The failure point is deterministic and independent of the guest user spa=
ce:</p>
<ul>
<li>no initrd, kernel panic (root=3D/dev/null): insn total 628827836/4 left=
</li>
<li>a 3-line static /init (write(1,&quot;A&quot;,1) loop + reboot): 6287912=
67/4 left</li>
<li>the original record-&gt;replay test probe (static Go init): 628794198/4=
 left</li>
</ul>
<p>identical across repeated runs. It also reproduces with -serial null and=
 without sleep=3Doff,align=3Doff.</p>
<p>Bisect. The regression comes from:</p>
<p>16ad9788b5368fb4aded10d1f050316ea6df9989  system/replay: Restrict icount=
 to system emulation</p>
<p>(v8.2.2 predates it; v9.1.0, v9.2.0 and master all fail; 16ad9788b5^ rep=
lays fine, 16ad9788b5 fails.)</p>
<p>Root cause. That commit added an !icount_enabled() shortcut to REPLAY_CL=
OCK and REPLAY_CLOCK_LOCKED in include/sysemu/replay.h:</p>
<p>#define REPLAY_CLOCK(clock, value)                                      =
<br>!icount_enabled() ? (value) :                                       <br=
>(replay_mode =3D=3D REPLAY_MODE_PLAY                                    <b=
r>? replay_read_clock((clock), icount_get_raw())                  <br>: rep=
lay_mode =3D=3D REPLAY_MODE_RECORD                             <br>? replay=
_save_clock((clock), (value), icount_get_raw())     <br>: (value))</p>
<p>replay_configure() is called early in qemu_init() (system/vl.c:3677) and=
 sets replay_mode (replay_enable()), while icount_configure() only runs lat=
er (via do_configure_icount, system/vl.c:2342). Any clock query in between =
sees replay_mode =3D=3D REPLAY_MODE_RECORD/PLAY but icount_enabled() =3D=3D=
 false, takes the (value) branch and returns the host clock instead of the =
logged value - the record and replay runs then observe different time and t=
he guest diverges (the serial event mismatch above).</p>
<p>Verification of the cause. Checking out 16ad9788b5 and deleting just the=
 two !icount_enabled() ? (value) : lines from include/sysemu/replay.h (rest=
oring the macro&#39;s pre-commit form) makes the record-&gt;replay pair abo=
ve exit 0 again.</p>
<p>Suggested fix. Do not gate REPLAY_CLOCK / REPLAY_CLOCK_LOCKED on icount_=
enabled() when replay_mode !=3D REPLAY_MODE_NONE (either revert that part o=
f 16ad9788b5 or configure icount before replay_configure()).</p>
<p>Regards,<br>Tenghu Zhang</p>
<br>
<div dir=3D"ltr" class=3D"gmail_signature" data-smartmail=3D"gmail_signatur=
e"><div dir=3D"ltr"><b>Best,</b><div><b>Tenghu</b></div></div></div>
</body></html>

--000000000000fe0840066401e3cd--

