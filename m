Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB36606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 12:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HH7d7ff0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjc0k-0006Ep-8D; Fri, 01 Jan 2027 07:45:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuyan19981@gmail.com>)
 id 1xjbNF-0008D7-Ob
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 07:04:47 -0500
Received: from mail-lf1-x12c.google.com ([2a00:1450:4864:20::12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wuyan19981@gmail.com>)
 id 1xjbNC-0003un-Am
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 07:04:45 -0500
Received: by mail-lf1-x12c.google.com with SMTP id
 2adb3069b0e04-5c5c022939aso6048014e87.3
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 04:04:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798805077; cv=none;
 d=google.com; s=arc-20260327;
 b=lbggzBSlPze9Gq6KnvpWz/tY1Ki00cL9+dT92uH1KVfcv8ZQkJqBS6gquN4HQAVVgj
 lf/qvFoO1olBebDT2FXJNSxXrYYqTE7t2OsABRczb3umf2JpIQtc4UYI0f4S6IAhCqa+
 XH0+ooFk/ztdd9BT4n1YepyzH1wOQTYenfMHSlpxtHjN2YyaLDtzNezZ18VXYaKwABr5
 lyyAErsEuOICbe1zgYRmzppd0yfeSHqBh9bsC+/TAqPtoplbtTNvZKxllEUxijjG0Hf5
 oFcKXAwW1ukkyM6cnnDJJL9+GTyWj6aSEl3VHcw4KqUiYouxDgv9Pqr4GfcHPJ7mGeT/
 oxfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=HV5bjx9qmHTIcBdOaIWq2hKNy5oqZjqy7r/15B/8QsY=;
 fh=j/7h5ej6V92FUYKFAe0LeydMW9uYf/Y9gybcIjqJUjM=;
 b=n4tHbwInkvJD417HRaO5/s0Z1/97NAX1P5c68jTfa3x6rQN3jK9esEERHX5SbMnUXJ
 hmpCa2f/QHnSf4xuzdWO+vmkyXi5w39WlHz2I7FjZqG+4Dj8E4VnqiT+M5s3kINFokxh
 6gQB7qGpAicAcpuXK3ZsdbVXvRlRyVIrs1PJBlCUO/Vq5Bt5Jtvam87xWFcWem0oy7l+
 PQTSXib8fs4y5eLd7erj3ovx/OlgyWPICkxozm5nGcVnq0j6qdoG7JpnPZpDvnz/CZDb
 LdKC5mwbaqw1rvxZaJ9Kr2wX/6HfeQIPoFvfTiFcRmv9ZQmJmg5xr9MAG42qkRbKXSZq
 62Gw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798805077; x=1799409877; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HV5bjx9qmHTIcBdOaIWq2hKNy5oqZjqy7r/15B/8QsY=;
 b=HH7d7ff0pDBNvbtsmy5b48mjRhiLLUMO8OYeij8fstjvgrxr+n1nPaBwVZ8e9aGcGO
 PbEhHhUgMrU9cxBEaq1cU/i0ErUu+i8jHsPqYYzSC6vkAwVzXd0ChIBDWGkd/+Szj6Er
 HFeRJ7jA7O6fnwp2UdzjAFWex7XwwvONJpO4CU0W7aoy9Py9bYssU89PB0aZNw3sU0ou
 uRlErnafNvokjgGFSpQOlq2gh/zeIKIzN8iLAtynSJbt2/P8NX2vx2UQqbCmBStx9gMq
 sS3C1Q6FvV8KNWCnayohQugkB0rcAqex3Js+kj1qIMZyHyF9wrCOwX8RuaxFZDRZp5vG
 jG+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798805077; x=1799409877;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=HV5bjx9qmHTIcBdOaIWq2hKNy5oqZjqy7r/15B/8QsY=;
 b=ljfNg2AYtlVUIT/3yKCqCQH5YqkNBeklBVtYRF4r0ZWH/ePqRQJ8Gkf3YMxHWyXz2K
 3e+Pi36roABt495ebgrAGtyPEsSoeiXAN6o8AZlgrQowx19mG1viUuSIH4wRx0P/jlvA
 qI0k/p9pqhC5Gu+HZSW9UmyT4RMo+zAGPerBfHvapfVRcirwjVilq/kXf0VPDly+Dbqf
 PSA8CKHksbVIt4ZBHyhJW6ukHIXHqs6POK2niDOxygV3osPEYJfd6BJycUDe7BAfcaW+
 QXjlAjurnWL5dtwb33sqfXSlaO5NHhwrWfBpTnAjUvTOAcmAwltvPL592VVMW3VGeY5W
 M5ww==
X-Gm-Message-State: AB4q+uHeFq1xwjM4YoPIrTaKnlhxwdJDhrfqo3UylqtA31o/phqAfUTj
 a2hiQ5QJ8u6c7VCmyY9cVZXU5ws8NJ/VAWZApkUQ4wmMM47B+s23xe0rfOR55AdKgst1denqHTR
 R4tFZruwKhfgXugVq78d6Rw6rjgDfkvhLm+C1Lg3eWA==
X-Gm-Gg: AZFdTZdaqEOtLWY3s7rh7laVMjV4/J3ykLp+FUIOyo/cGcmDNMVTEYkYp2YA0E3KVQL
 Ncei3dhkiX1BHlgqILHkidEE1eJ5B2jmIKNA8709sEZB1T1ODreKHRguxjq5crBkGihs7lVdSWO
 xN8N5lRrEwGNbzdEqIAJgzHBO1o5S50P4YCSSUdYnEyjMVHTHlno061P7G7Sj+3fo+t+49BFncB
 tLGqrtGSn1t4Hj+aXXr+TVMso5xWS7JUqtVYMBmi/RLz9VKFxNTAaZWhVB100RUquP7uf0Oi9Os
 98xYhsu/h4on+VBo9k8A7Wvhwt2X/jJdwiXtqCc91ks03S4inS577io/dz/1oU4u6EJ7VMJO9zl
 +UG+fOdKMMrlmN9qQSxtyq2dJanYEmjQflUAoCPJHy/qRnt7hj0MnTwyU+5WZ42Y87X6PMCF3nE
 uge6UGm8EZ3jUNLWG1uqVwchc6XfNj1PEJHbtlug==
X-Received: by 2002:a05:6512:3d94:b0:5c5:5c16:db6e with SMTP id
 2adb3069b0e04-5c5a3cf9ddcmr7591000e87.19.1798805076357; Fri, 01 Jan 2027
 04:04:36 -0800 (PST)
Received: from 450283536596 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 07:04:34 -0500
From: Tenghu Zhang <wuyan19981@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 1 Jan 2027 07:04:34 -0500
X-Gm-Features: Aa3M54oF7l0vQ7JJSGoElx7euZkpxcOjYWLEwdSF-FscS2MPK1ypGLMZ0rFL788
Message-ID: <CANYdAaJtk5s9ab_MFEXtF5Gy8bGy4NESKb5+XfnvXDo6wodnyw@mail.gmail.com>
Subject: [RFC PATCH] record/replay: rebase SMP record/replay, fix three
 unrecorded-event bugs
To: qemu-devel@nongnu.org
Cc: npiggin@gmail.com, pavel@dovgalyuk.name, pbonzini@redhat.com, 
 richard.henderson@linaro.org
Content-Type: multipart/mixed; boundary="00000000000098dfe7066400f145"
Received-SPF: pass client-ip=2a00:1450:4864:20::12c;
 envelope-from=wuyan19981@gmail.com; helo=mail-lf1-x12c.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 01 Jan 2027 07:45:28 -0500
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
X-Spam-Status: No, score=-2.7 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000098dfe7066400f145
Content-Type: multipart/alternative; boundary="00000000000098dfe5066400f143"

--00000000000098dfe5066400f143
Content-Type: text/plain; charset="UTF-8"

Hi,

RFC v2 "record-replay: support SMP target machine" (Piggin, 2023-08) no
longer applies to master (patchew: failed in applying to current master). I
ported it forward to current master (a8576ec, 11.2.50) and tested -smp 2
record and replay on x86 with an Alpine guest (-accel tcg,thread=single
-icount shift=8,sleep=off,align=off, static Go init: 4 goroutines,
time.Sleep every step, SHA-256 over state printed to the serial console).

On top of the RFC the port carries three fixes; each is an event that is
visible to the guest but never recorded, so record and replay take
different paths and the guest #GPs far from the cause:

   1.

   CPU_INTERRUPT_POLL. need_replay_interrupt() (x86_need_replay_interrupt)
   reports it as not needing recording, but cpu_handle_interrupt() skips the
   whole interrupt block in PLAY while !replay_has_interrupt(), so the POLL
   stays latched and is later delivered ahead of a recorded interrupt,
   swallowing that event. Fixed by only skipping the block when the pending
   requests are ones the log records:

   if (replay_mode == REPLAY_MODE_PLAY && !replay_has_interrupt() &&
   (!cpu->cc->tcg_ops->need_replay_interrupt ||
   cpu->cc->tcg_ops->need_replay_interrupt(cpu->interrupt_request)))

(The 8.2.2 version of the same fix used a TARGET_I386 #if; this is the
target-independent form, needed because cpu-exec.c is target-agnostic now.)

   2. CPU_INTERRUPT_INIT forfeits the icount slice budget.
   target/i386/helper.c do_cpu_init() calls cpu_reset(), which zeroes
   neg.icount_decr, so the unconsumed budget of the INIT slice is accounted as
   executed and written as a bogus INSTR event; replay then executes those
   instructions on the freshly reset AP. Fixed by preserving neg.icount_decr
   and icount_extra across cpu_reset().
   3. PLAY must consume recorded switch events at the top of the RR loop.
   The RFC only consumes a switch in PLAY through the end-of-slice path; when
   a recorded SWITCH_CPU is the next event after an empty slice (icount kick)
   or an interleaved CHECKPOINT_CLOCK_VIRTUAL, cpu already equals rr_last_cpu
   and the replay spins. The port consumes every pending switch at the top of
   the loop and replaces the post-exec cpu = CPU_NEXT(cpu) with an explicit
   per-mode step; PLAY also aborts with "REPLAY DIVERGED" instead of hanging
   if the log and the replay disagree.

Measured (QEMU 8.2.2, the tree the series was originally tested on; the
8.2.2-shaped patch is what the numbers come from):

   - -smp 2 record -> 3/3 replays reach the identical hash, same switch
   icounts;
   - -smp 1 record -> replay identical (regression check);
   - a 10x longer probe (N=200000) record -> replay identical.

Caveat on current master: I could not validate the rebased series there,
because master cannot replay its own 1-vCPU icount record of the same
probe, with or without this series:

qemu-system-x86_64 ... -smp 1 -icount
shift=8,sleep=off,align=off,rr=record,rrfile=r.rr ...
qemu-system-x86_64 ... -smp 1 -icount
shift=8,sleep=off,align=off,rr=replay,rrfile=r.rr ...
qemu-system-x86_64: Missing character write event in the replay log
(insn total 628794198/4 left, event 22614 is EVENT_INSTRUCTION)

It reproduces with -serial file:, -serial null, with and without
sleep=off,align=off, and at the same instruction count each time (so it is
not a host timing race). The same record/replay pair on 8.2.2 with the
patched tree replays bit-for-bit. I have not bisected it; happy to if
useful, but the SMP series cannot be validated on master until that is
fixed.

The rebased patch is attached as plain text
(qemu-master-11.2-smp-replay.diff.txt). It compiles cleanly on master
(--target-list=x86_64-softmmu) and -smp 2 record runs; the replay half is
untested on master for the reason above.

Regards,
Tenghu Zhang

*Best,*
*Tenghu*

--00000000000098dfe5066400f143
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable


<html><head><meta charset=3D"utf-8"></head><body>
<p>Hi,</p>
<p>RFC v2 &quot;record-replay: support SMP target machine&quot; (Piggin, 20=
23-08) no longer applies to master (patchew: failed in applying to current =
master). I ported it forward to current master (a8576ec, 11.2.50) and teste=
d -smp 2 record and replay on x86 with an Alpine guest (-accel tcg,thread=
=3Dsingle -icount shift=3D8,sleep=3Doff,align=3Doff, static Go init: 4 goro=
utines, time.Sleep every step, SHA-256 over state printed to the serial con=
sole).</p>
<p>On top of the RFC the port carries three fixes; each is an event that is=
 visible to the guest but never recorded, so record and replay take differe=
nt paths and the guest #GPs far from the cause:</p>
<ol>
<li><p>CPU_INTERRUPT_POLL. need_replay_interrupt() (x86_need_replay_interru=
pt) reports it as not needing recording, but cpu_handle_interrupt() skips t=
he whole interrupt block in PLAY while !replay_has_interrupt(), so the POLL=
 stays latched and is later delivered ahead of a recorded interrupt, swallo=
wing that event. Fixed by only skipping the block when the pending requests=
 are ones the log records:</p>
<p> if (replay_mode =3D=3D REPLAY_MODE_PLAY &amp;&amp; !replay_has_interrup=
t() &amp;&amp; (!cpu-&gt;cc-&gt;tcg_ops-&gt;need_replay_interrupt || cpu-&g=
t;cc-&gt;tcg_ops-&gt;need_replay_interrupt(cpu-&gt;interrupt_request)))</p>=
</li>
</ol>
<p>(The 8.2.2 version of the same fix used a TARGET_I386 #if; this is the t=
arget-independent form, needed because cpu-exec.c is target-agnostic now.)<=
/p>
<ol start=3D"2">
<li>CPU_INTERRUPT_INIT forfeits the icount slice budget. target/i386/helper=
.c do_cpu_init() calls cpu_reset(), which zeroes neg.icount_decr, so the un=
consumed budget of the INIT slice is accounted as executed and written as a=
 bogus INSTR event; replay then executes those instructions on the freshly =
reset AP. Fixed by preserving neg.icount_decr and icount_extra across cpu_r=
eset().</li>
<li>PLAY must consume recorded switch events at the top of the RR loop. The=
 RFC only consumes a switch in PLAY through the end-of-slice path; when a r=
ecorded SWITCH_CPU is the next event after an empty slice (icount kick) or =
an interleaved CHECKPOINT_CLOCK_VIRTUAL, cpu already equals rr_last_cpu and=
 the replay spins. The port consumes every pending switch at the top of the=
 loop and replaces the post-exec cpu =3D CPU_NEXT(cpu) with an explicit per=
-mode step; PLAY also aborts with &quot;REPLAY DIVERGED&quot; instead of ha=
nging if the log and the replay disagree.</li>
</ol>
<p>Measured (QEMU 8.2.2, the tree the series was originally tested on; the =
8.2.2-shaped patch is what the numbers come from):</p>
<ul>
<li>-smp 2 record -&gt; 3/3 replays reach the identical hash, same switch i=
counts;</li>
<li>-smp 1 record -&gt; replay identical (regression check);</li>
<li>a 10x longer probe (N=3D200000) record -&gt; replay identical.</li>
</ul>
<p>Caveat on current master: I could not validate the rebased series there,=
 because master cannot replay its own 1-vCPU icount record of the same prob=
e, with or without this series:</p>
<p>qemu-system-x86_64 ... -smp 1 -icount shift=3D8,sleep=3Doff,align=3Doff,=
rr=3Drecord,rrfile=3Dr.rr ...<br>qemu-system-x86_64 ... -smp 1 -icount shif=
t=3D8,sleep=3Doff,align=3Doff,rr=3Dreplay,rrfile=3Dr.rr ...<br>qemu-system-=
x86_64: Missing character write event in the replay log<br>(insn total 6287=
94198/4 left, event 22614 is EVENT_INSTRUCTION)</p>
<p>It reproduces with -serial file:, -serial null, with and without sleep=
=3Doff,align=3Doff, and at the same instruction count each time (so it is n=
ot a host timing race). The same record/replay pair on 8.2.2 with the patch=
ed tree replays bit-for-bit. I have not bisected it; happy to if useful, bu=
t the SMP series cannot be validated on master until that is fixed.</p>
<p>The rebased patch is attached as plain text (qemu-master-11.2-smp-replay=
.diff.txt). It compiles cleanly on master (--target-list=3Dx86_64-softmmu) =
and -smp 2 record runs; the replay half is untested on master for the reaso=
n above.</p>
<p>Regards,<br>Tenghu Zhang</p>
<br>
<div dir=3D"ltr" class=3D"gmail_signature" data-smartmail=3D"gmail_signatur=
e"><div dir=3D"ltr"><b>Best,</b><div><b>Tenghu</b></div></div></div>
</body></html>

--00000000000098dfe5066400f143--

--00000000000098dfe7066400f145
Content-Type: text/plain; charset="US-ASCII"; name="qemu-master-11.2-smp-replay.diff.txt"
Content-Disposition: attachment; 
	filename="qemu-master-11.2-smp-replay.diff.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: 3555b7e6de707296_0.1

ZGlmZiAtLWdpdCBhL2FjY2VsL3RjZy9jcHUtZXhlYy5jIGIvYWNjZWwvdGNnL2NwdS1leGVjLmMK
aW5kZXggY2JhNGU2My4uOTM4OTdiZiAxMDA2NDQKLS0tIGEvYWNjZWwvdGNnL2NwdS1leGVjLmMK
KysrIGIvYWNjZWwvdGNnL2NwdS1leGVjLmMKQEAgLTgxNSw3ICs4MTUsMTcgQEAgc3RhdGljIGlu
bGluZSBib29sIGNwdV9oYW5kbGVfaW50ZXJydXB0KENQVVN0YXRlICpjcHUsCiAgICAgICAgICAg
ICBicWxfdW5sb2NrKCk7CiAgICAgICAgICAgICByZXR1cm4gdHJ1ZTsKICAgICAgICAgfQotICAg
ICAgICBpZiAocmVwbGF5X21vZGUgPT0gUkVQTEFZX01PREVfUExBWSAmJiAhcmVwbGF5X2hhc19p
bnRlcnJ1cHQoKSkgeworICAgICAgICAvKgorICAgICAgICAgKiBPbmx5IHNraXAgdGhlIGludGVy
cnVwdCBibG9jayBpbiBQTEFZIHdoZW4gdGhlIHBlbmRpbmcgaW50ZXJydXB0CisgICAgICAgICAq
IHJlcXVlc3RzIGFyZSBvbmVzIHRoZSBsb2cgcmVjb3Jkcy4gIEEgcmVxdWVzdCB0aGF0CisgICAg
ICAgICAqIG5lZWRfcmVwbGF5X2ludGVycnVwdCgpIHJlcG9ydHMgYXMgbm90IHJlY29yZGVkIChl
LmcuIHRoZSB4ODYKKyAgICAgICAgICogdmlydHVhbCBDUFVfSU5URVJSVVBUX1BPTEwgZXZlbnQp
IG11c3Qgc3RpbGwgYmUgc2VydmljZWQgaGVyZSwKKyAgICAgICAgICogb3RoZXJ3aXNlIGl0IHN0
YXlzIGxhdGNoZWQgYW5kIGlzIGxhdGVyIGRlbGl2ZXJlZCBhaGVhZCBvZiBhCisgICAgICAgICAq
IHJlY29yZGVkIGludGVycnVwdCwgc3dhbGxvd2luZyB0aGF0IGV2ZW50LgorICAgICAgICAgKi8K
KyAgICAgICAgaWYgKHJlcGxheV9tb2RlID09IFJFUExBWV9NT0RFX1BMQVkgJiYgIXJlcGxheV9o
YXNfaW50ZXJydXB0KCkgJiYKKyAgICAgICAgICAgICghY3B1LT5jYy0+dGNnX29wcy0+bmVlZF9y
ZXBsYXlfaW50ZXJydXB0IHx8CisgICAgICAgICAgICAgY3B1LT5jYy0+dGNnX29wcy0+bmVlZF9y
ZXBsYXlfaW50ZXJydXB0KGNwdS0+aW50ZXJydXB0X3JlcXVlc3QpKSkgewogICAgICAgICAgICAg
LyogRG8gbm90aGluZyAqLwogICAgICAgICB9IGVsc2UgaWYgKGNwdV90ZXN0X2ludGVycnVwdChj
cHUsIENQVV9JTlRFUlJVUFRfSEFMVCkpIHsKICAgICAgICAgICAgIHJlcGxheV9pbnRlcnJ1cHQo
KTsKZGlmZiAtLWdpdCBhL2FjY2VsL3RjZy90Y2ctYWNjZWwtb3BzLWljb3VudC5jIGIvYWNjZWwv
dGNnL3RjZy1hY2NlbC1vcHMtaWNvdW50LmMKaW5kZXggMDMxM2E0ZC4uOWU3NWI0NyAxMDA2NDQK
LS0tIGEvYWNjZWwvdGNnL3RjZy1hY2NlbC1vcHMtaWNvdW50LmMKKysrIGIvYWNjZWwvdGNnL3Rj
Zy1hY2NlbC1vcHMtaWNvdW50LmMKQEAgLTkzLDEwICs5MywxNSBAQCB2b2lkIGljb3VudF9oYW5k
bGVfZGVhZGxpbmUodm9pZCkKIGludDY0X3QgaWNvdW50X3BlcmNwdV9idWRnZXQoaW50IGNwdV9j
b3VudCkKIHsKICAgICBpbnQ2NF90IGxpbWl0ID0gaWNvdW50X2dldF9saW1pdCgpOwotICAgIGlu
dDY0X3QgdGltZXNsaWNlID0gbGltaXQgLyBjcHVfY291bnQ7CisgICAgaW50NjRfdCB0aW1lc2xp
Y2U7CiAKLSAgICBpZiAodGltZXNsaWNlID09IDApIHsKKyAgICBpZiAocmVwbGF5X21vZGUgPT0g
UkVQTEFZX01PREVfUExBWSkgewogICAgICAgICB0aW1lc2xpY2UgPSBsaW1pdDsKKyAgICB9IGVs
c2UgeworICAgICAgICB0aW1lc2xpY2UgPSBsaW1pdCAvIGNwdV9jb3VudDsKKyAgICAgICAgaWYg
KHRpbWVzbGljZSA9PSAwKSB7CisgICAgICAgICAgICB0aW1lc2xpY2UgPSBsaW1pdDsKKyAgICAg
ICAgfQogICAgIH0KIAogICAgIHJldHVybiB0aW1lc2xpY2U7CmRpZmYgLS1naXQgYS9hY2NlbC90
Y2cvdGNnLWFjY2VsLW9wcy1yci5jIGIvYWNjZWwvdGNnL3RjZy1hY2NlbC1vcHMtcnIuYwppbmRl
eCBkNmMyZmMwLi4wZTc4MjBkIDEwMDY0NAotLS0gYS9hY2NlbC90Y2cvdGNnLWFjY2VsLW9wcy1y
ci5jCisrKyBiL2FjY2VsL3RjZy90Y2ctYWNjZWwtb3BzLXJyLmMKQEAgLTI3LDYgKzI3LDcgQEAK
ICNpbmNsdWRlICJxZW11L2xvY2thYmxlLmgiCiAjaW5jbHVkZSAic3lzdGVtL3RjZy5oIgogI2lu
Y2x1ZGUgInN5c3RlbS9yZXBsYXkuaCIKKyNpbmNsdWRlICJzeXN0ZW0vcmVzZXQuaCIKICNpbmNs
dWRlICJleGVjL2ljb3VudC5oIgogI2luY2x1ZGUgInFlbXUvbWFpbi1sb29wLmgiCiAjaW5jbHVk
ZSAicWVtdS9ub3RpZnkuaCIKQEAgLTYyLDYgKzYzLDE5IEBAIHZvaWQgcnJfa2lja192Y3B1X3Ro
cmVhZChDUFVTdGF0ZSAqdW51c2VkKQogCiBzdGF0aWMgUUVNVVRpbWVyICpycl9raWNrX3ZjcHVf
dGltZXI7CiBzdGF0aWMgQ1BVU3RhdGUgKnJyX2N1cnJlbnRfY3B1Oworc3RhdGljIENQVVN0YXRl
ICpycl9uZXh0X2NwdTsKK3N0YXRpYyBDUFVTdGF0ZSAqcnJfbGFzdF9jcHU7CisKK3N0YXRpYyB2
b2lkIHJlY29yZF9yZXBsYXlfcmVzZXQodm9pZCAqcGFyYW0pCit7CisgICAgaWYgKHJyX2tpY2tf
dmNwdV90aW1lcikgeworICAgICAgICB0aW1lcl9kZWwocnJfa2lja192Y3B1X3RpbWVyKTsKKyAg
ICB9CisgICAgZ19hc3NlcnQoIXJyX2N1cnJlbnRfY3B1KTsKKyAgICBycl9uZXh0X2NwdSA9IE5V
TEw7CisgICAgcnJfbGFzdF9jcHUgPSBmaXJzdF9jcHU7CisgICAgY3VycmVudF9jcHUgPSBOVUxM
OworfQogCiBzdGF0aWMgaW5saW5lIGludDY0X3QgcnJfbmV4dF9raWNrX3RpbWUodm9pZCkKIHsK
QEAgLTExMSw3ICsxMjUsOSBAQCBzdGF0aWMgdm9pZCBycl93YWl0X2lvX2V2ZW50KHZvaWQpCiAg
ICAgQ1BVU3RhdGUgKmNwdTsKIAogICAgIHdoaWxlIChhbGxfY3B1X3RocmVhZHNfaWRsZSgpKSB7
Ci0gICAgICAgIHJyX3N0b3Bfa2lja190aW1lcigpOworICAgICAgICBpZiAoIWljb3VudF9lbmFi
bGVkKCkpIHsKKyAgICAgICAgICAgIHJyX3N0b3Bfa2lja190aW1lcigpOworICAgICAgICB9CiAg
ICAgICAgIHFlbXVfY29uZF93YWl0X2JxbChmaXJzdF9jcHUtPmhhbHRfY29uZCk7CiAgICAgfQog
CkBAIC0xODMsNiArMTk5LDggQEAgc3RhdGljIHZvaWQgKnJyX2NwdV90aHJlYWRfZm4odm9pZCAq
YXJnKQogICAgIE5vdGlmaWVyIGZvcmNlX3JjdTsKICAgICBDUFVTdGF0ZSAqY3B1ID0gYXJnOwog
CisgICAgcWVtdV9yZWdpc3Rlcl9yZXNldChyZWNvcmRfcmVwbGF5X3Jlc2V0LCBOVUxMKTsKKwog
ICAgIGFzc2VydCh0Y2dfZW5hYmxlZCgpKTsKICAgICByY3VfcmVnaXN0ZXJfdGhyZWFkKCk7CiAg
ICAgZm9yY2VfcmN1Lm5vdGlmeSA9IHJyX2ZvcmNlX3JjdTsKQEAgLTI0MCw2ICsyNTgsMzIgQEAg
c3RhdGljIHZvaWQgKnJyX2NwdV90aHJlYWRfZm4odm9pZCAqYXJnKQogICAgICAgICByZXBsYXlf
bXV0ZXhfbG9jaygpOwogICAgICAgICBicWxfbG9jaygpOwogCisgICAgICAgIGlmICghcnJfbmV4
dF9jcHUpIHsKKyAgICAgICAgICAgIHFhdG9taWNfc2V0X21iKCZycl9uZXh0X2NwdSwgZmlyc3Rf
Y3B1KTsKKyAgICAgICAgfQorICAgICAgICBjcHUgPSBycl9uZXh0X2NwdTsKKworICAgICAgICBp
ZiAocmVwbGF5X21vZGUgPT0gUkVQTEFZX01PREVfUExBWSkgeworICAgICAgICAgICAgLyoKKyAg
ICAgICAgICAgICAqIENvbnN1bWUgZXZlcnkgcmVjb3JkZWQgQ1BVIHN3aXRjaCBiZWZvcmUgZG9p
bmcgYW55dGhpbmcgZWxzZS4KKyAgICAgICAgICAgICAqIEEgc3dpdGNoIGV2ZW50IG1heSBiZWNv
bWUgdmlzaWJsZSBhZnRlciB0aGUgbG9vcCBib2R5IHdhcworICAgICAgICAgICAgICogc2tpcHBl
ZCAoZXhpdF9yZXF1ZXN0IHNldCBieSBhbiBpY291bnQga2ljaykgb3IgYWZ0ZXIgYQorICAgICAg
ICAgICAgICogY2hlY2twb2ludCBldmVudCwgd2hlbiBjcHUgYWxyZWFkeSBlcXVhbHMgcnJfbGFz
dF9jcHUuCisgICAgICAgICAgICAgKi8KKyAgICAgICAgICAgIHdoaWxlIChyZXBsYXlfaGFzX3N3
aXRjaF9jcHUoKSkgeworICAgICAgICAgICAgICAgIHJlcGxheV9zd2l0Y2hfY3B1KCk7CisgICAg
ICAgICAgICAgICAgY3B1ID0gQ1BVX05FWFQoY3B1KTsKKyAgICAgICAgICAgICAgICBpZiAoIWNw
dSkgeworICAgICAgICAgICAgICAgICAgICBjcHUgPSBmaXJzdF9jcHU7CisgICAgICAgICAgICAg
ICAgfQorICAgICAgICAgICAgICAgIHFhdG9taWNfc2V0X21iKCZycl9sYXN0X2NwdSwgY3B1KTsK
KyAgICAgICAgICAgICAgICBxYXRvbWljX3NldF9tYigmcnJfbmV4dF9jcHUsIGNwdSk7CisgICAg
ICAgICAgICB9CisgICAgICAgIH0gZWxzZSBpZiAoY3B1ICE9IHJyX2xhc3RfY3B1KSB7CisgICAg
ICAgICAgICByZXBsYXlfc3dpdGNoX2NwdSgpOworICAgICAgICAgICAgcWF0b21pY19zZXRfbWIo
JnJyX2xhc3RfY3B1LCBjcHUpOworICAgICAgICB9CisKICAgICAgICAgaWYgKGljb3VudF9lbmFi
bGVkKCkpIHsKICAgICAgICAgICAgIGludCBjcHVfY291bnQgPSBycl9jcHVfY291bnQoKTsKIApA
QCAtMjU2LDEwICszMDAsNiBAQCBzdGF0aWMgdm9pZCAqcnJfY3B1X3RocmVhZF9mbih2b2lkICph
cmcpCiAKICAgICAgICAgcmVwbGF5X211dGV4X3VubG9jaygpOwogCi0gICAgICAgIGlmICghY3B1
KSB7Ci0gICAgICAgICAgICBjcHUgPSBmaXJzdF9jcHU7Ci0gICAgICAgIH0KLQogICAgICAgICB3
aGlsZSAoY3B1ICYmIGNwdV93b3JrX2xpc3RfZW1wdHkoY3B1KSkgewogICAgICAgICAgICAgLyoK
ICAgICAgICAgICAgICAqIFN0b3JlIHJyX2N1cnJlbnRfY3B1IGJlZm9yZSBldmFsdWF0aW5nIGNw
dS0+ZXhpdF9yZXF1ZXN0LgpAQCAtMzA1LDkgKzM0NSw0MCBAQCBzdGF0aWMgdm9pZCAqcnJfY3B1
X3RocmVhZF9mbih2b2lkICphcmcpCiAgICAgICAgICAgICAgICAgYnJlYWs7CiAgICAgICAgICAg
ICB9CiAKLSAgICAgICAgICAgIGNwdSA9IENQVV9ORVhUKGNwdSk7CisgICAgICAgICAgICBpZiAo
cmVwbGF5X21vZGUgPT0gUkVQTEFZX01PREVfTk9ORSkgeworICAgICAgICAgICAgICAgIGNwdSA9
IENQVV9ORVhUKGNwdSk7CisgICAgICAgICAgICB9IGVsc2UgaWYgKHJlcGxheV9tb2RlID09IFJF
UExBWV9NT0RFX1JFQ09SRCkgeworICAgICAgICAgICAgICAgIGNwdSA9IENQVV9ORVhUKGNwdSk7
CisgICAgICAgICAgICAgICAgYnJlYWs7CisgICAgICAgICAgICB9IGVsc2UgaWYgKHJlcGxheV9t
b2RlID09IFJFUExBWV9NT0RFX1BMQVkpIHsKKyAgICAgICAgICAgICAgICBzdGF0aWMgdWludDY0
X3QgbGFzdF9pYzsKKyAgICAgICAgICAgICAgICBzdGF0aWMgaW50IHNwaW5zOworICAgICAgICAg
ICAgICAgIHVpbnQ2NF90IGN1cl9pYzsKKworICAgICAgICAgICAgICAgIGJxbF91bmxvY2soKTsK
KyAgICAgICAgICAgICAgICByZXBsYXlfbXV0ZXhfbG9jaygpOworICAgICAgICAgICAgICAgIGJx
bF9sb2NrKCk7CisKKyAgICAgICAgICAgICAgICBjdXJfaWMgPSByZXBsYXlfZ2V0X2N1cnJlbnRf
aWNvdW50KCk7CisgICAgICAgICAgICAgICAgaWYgKGN1cl9pYyA9PSBsYXN0X2ljKSB7CisgICAg
ICAgICAgICAgICAgICAgIGlmICgrK3NwaW5zID4gMjAwMDAwKSB7CisgICAgICAgICAgICAgICAg
ICAgICAgICBmcHJpbnRmKHN0ZGVyciwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IlJFUExBWSBESVZFUkdFRDogbm8gaWNvdW50IHByb2dyZXNzIGF0ICVsbHVcbiIsCisgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICh1bnNpZ25lZCBsb25nIGxvbmcpY3VyX2ljKTsKKyAg
ICAgICAgICAgICAgICAgICAgICAgIGV4aXQoMSk7CisgICAgICAgICAgICAgICAgICAgIH0KKyAg
ICAgICAgICAgICAgICB9IGVsc2UgeworICAgICAgICAgICAgICAgICAgICBzcGlucyA9IDA7Cisg
ICAgICAgICAgICAgICAgICAgIGxhc3RfaWMgPSBjdXJfaWM7CisgICAgICAgICAgICAgICAgfQor
ICAgICAgICAgICAgICAgIHJlcGxheV9oYXNfc3dpdGNoX2NwdSgpOworICAgICAgICAgICAgICAg
IHJlcGxheV9tdXRleF91bmxvY2soKTsKKyAgICAgICAgICAgICAgICBicmVhazsKKyAgICAgICAg
ICAgIH0KICAgICAgICAgfSAvKiB3aGlsZSAoY3B1ICYmICFjcHUtPmV4aXRfcmVxdWVzdCkuLiAq
LwogCisgICAgICAgIHFhdG9taWNfc2V0KCZycl9uZXh0X2NwdSwgY3B1KTsKKwogICAgICAgICAv
KiBEb2VzIG5vdCBuZWVkIGEgbWVtb3J5IGJhcnJpZXIgYmVjYXVzZSBhIHNwdXJpb3VzIHdha2V1
cCBpcyBva2F5LiAgKi8KICAgICAgICAgcWF0b21pY19zZXQoJnJyX2N1cnJlbnRfY3B1LCBOVUxM
KTsKICAgICB9CmRpZmYgLS1naXQgYS9pbmNsdWRlL2V4ZWMvcmVwbGF5LWNvcmUuaCBiL2luY2x1
ZGUvZXhlYy9yZXBsYXktY29yZS5oCmluZGV4IDI0NGM3N2EuLjU0M2MxMjkgMTAwNjQ0Ci0tLSBh
L2luY2x1ZGUvZXhlYy9yZXBsYXktY29yZS5oCisrKyBiL2luY2x1ZGUvZXhlYy9yZXBsYXktY29y
ZS5oCkBAIC01Miw2ICs1Miw5IEBAIHZvaWQgcmVwbGF5X2dkYl9hdHRhY2hlZCh2b2lkKTsKIAog
LyogSW50ZXJydXB0cyBhbmQgZXhjZXB0aW9ucyAqLwogCitib29sIHJlcGxheV9zd2l0Y2hfY3B1
KHZvaWQpOworYm9vbCByZXBsYXlfaGFzX3N3aXRjaF9jcHUodm9pZCk7CisKIC8qIENhbGxlZCBi
eSBleGNlcHRpb24gaGFuZGxlciB0byB3cml0ZSBvciByZWFkIGV4Y2VwdGlvbiBwcm9jZXNzaW5n
IGV2ZW50cyAqLwogYm9vbCByZXBsYXlfZXhjZXB0aW9uKHZvaWQpOwogLyoKZGlmZiAtLWdpdCBh
L3JlcGxheS9yZXBsYXktaW50ZXJuYWwuaCBiL3JlcGxheS9yZXBsYXktaW50ZXJuYWwuaAppbmRl
eCA0MmMzOTM1Li5jZGY4NWYyIDEwMDY0NAotLS0gYS9yZXBsYXkvcmVwbGF5LWludGVybmFsLmgK
KysrIGIvcmVwbGF5L3JlcGxheS1pbnRlcm5hbC5oCkBAIC02Myw2ICs2Myw4IEBAIGVudW0gUmVw
bGF5RXZlbnRzIHsKICAgICAvKiBzb21lIG9mIGdyZWF0ZXIgY29kZXMgYXJlIHJlc2VydmVkIGZv
ciBjaGVja3BvaW50cyAqLwogICAgIEVWRU5UX0NIRUNLUE9JTlQsCiAgICAgRVZFTlRfQ0hFQ0tQ
T0lOVF9MQVNUID0gRVZFTlRfQ0hFQ0tQT0lOVCArIENIRUNLUE9JTlRfQ09VTlQgLSAxLAorICAg
IC8qIHRoZSByb3VuZC1yb2JpbiBzY2hlZHVsZXIgc3dpdGNoZWQgdG8gdGhlIG5leHQgdkNQVSAq
LworICAgIEVWRU5UX1NXSVRDSF9DUFUsCiAgICAgLyogZW5kIG9mIGxvZyBldmVudCAqLwogICAg
IEVWRU5UX0VORCwKICAgICBFVkVOVF9DT1VOVApkaWZmIC0tZ2l0IGEvcmVwbGF5L3JlcGxheS5j
IGIvcmVwbGF5L3JlcGxheS5jCmluZGV4IDE0NDM3YjMuLmNhOWJjYTIgMTAwNjQ0Ci0tLSBhL3Jl
cGxheS9yZXBsYXkuYworKysgYi9yZXBsYXkvcmVwbGF5LmMKQEAgLTE5OSw2ICsxOTksMzggQEAg
dm9pZCByZXBsYXlfYWNjb3VudF9leGVjdXRlZF9pbnN0cnVjdGlvbnModm9pZCkKICAgICB9CiB9
CiAKK2Jvb2wgcmVwbGF5X3N3aXRjaF9jcHUodm9pZCkKK3sKKyAgICBpZiAocmVwbGF5X21vZGUg
PT0gUkVQTEFZX01PREVfUkVDT1JEKSB7CisgICAgICAgIGdfYXNzZXJ0KHJlcGxheV9tdXRleF9s
b2NrZWQoKSk7CisgICAgICAgIHJlcGxheV9zYXZlX2luc3RydWN0aW9ucygpOworICAgICAgICBy
ZXBsYXlfcHV0X2V2ZW50KEVWRU5UX1NXSVRDSF9DUFUpOworICAgICAgICByZXR1cm4gdHJ1ZTsK
KyAgICB9IGVsc2UgaWYgKHJlcGxheV9tb2RlID09IFJFUExBWV9NT0RFX1BMQVkpIHsKKyAgICAg
ICAgYm9vbCByZXMgPSByZXBsYXlfaGFzX3N3aXRjaF9jcHUoKTsKKyAgICAgICAgaWYgKHJlcykg
eworICAgICAgICAgICAgcmVwbGF5X2ZpbmlzaF9ldmVudCgpOworICAgICAgICB9IGVsc2Ugewor
ICAgICAgICAgICAgZ19hc3NlcnRfbm90X3JlYWNoZWQoKTsKKyAgICAgICAgfQorICAgICAgICBy
ZXR1cm4gcmVzOworICAgIH0KKworICAgIHJldHVybiB0cnVlOworfQorCitib29sIHJlcGxheV9o
YXNfc3dpdGNoX2NwdSh2b2lkKQoreworICAgIGJvb2wgcmVzID0gZmFsc2U7CisgICAgaWYgKHJl
cGxheV9tb2RlID09IFJFUExBWV9NT0RFX1BMQVkpIHsKKyAgICAgICAgZ19hc3NlcnQocmVwbGF5
X211dGV4X2xvY2tlZCgpKTsKKyAgICAgICAgcmVwbGF5X2FjY291bnRfZXhlY3V0ZWRfaW5zdHJ1
Y3Rpb25zKCk7CisgICAgICAgIHJlcyA9IHJlcGxheV9uZXh0X2V2ZW50X2lzKEVWRU5UX1NXSVRD
SF9DUFUpOworICAgIH0KKworICAgIHJldHVybiByZXM7Cit9CisKIGJvb2wgcmVwbGF5X2V4Y2Vw
dGlvbih2b2lkKQogewogCmRpZmYgLS1naXQgYS9zeXN0ZW0vdmwuYyBiL3N5c3RlbS92bC5jCmlu
ZGV4IDA5NTc0ZWIuLjgwYWVmYzAgMTAwNjQ0Ci0tLSBhL3N5c3RlbS92bC5jCisrKyBiL3N5c3Rl
bS92bC5jCkBAIC0yMDE4LDEwICsyMDE4LDYgQEAgc3RhdGljIHZvaWQgcWVtdV9hcHBseV9tYWNo
aW5lX29wdGlvbnMoUURpY3QgKnFkaWN0KQogICAgICAgICAvKiBmYWxsIGJhY2sgdG8gdGhlIC1r
ZXJuZWwvLWFwcGVuZCAqLwogICAgICAgICBzZW1paG9zdGluZ19hcmdfZmFsbGJhY2soY3VycmVu
dF9tYWNoaW5lLT5rZXJuZWxfZmlsZW5hbWUsIGN1cnJlbnRfbWFjaGluZS0+a2VybmVsX2NtZGxp
bmUpOwogICAgIH0KLQotICAgIGlmIChjdXJyZW50X21hY2hpbmUtPnNtcC5jcHVzID4gMSkgewot
ICAgICAgICByZXBsYXlfYWRkX2Jsb2NrZXIoIm11bHRpcGxlIENQVXMiKTsKLSAgICB9CiB9CiAK
IHN0YXRpYyB2b2lkIHFlbXVfY3JlYXRlX2Vhcmx5X2JhY2tlbmRzKHZvaWQpCmRpZmYgLS1naXQg
YS90YXJnZXQvaTM4Ni9oZWxwZXIuYyBiL3RhcmdldC9pMzg2L2hlbHBlci5jCmluZGV4IGNiMjUw
MTguLjkyMWY4M2YgMTAwNjQ0Ci0tLSBhL3RhcmdldC9pMzg2L2hlbHBlci5jCisrKyBiL3Rhcmdl
dC9pMzg2L2hlbHBlci5jCkBAIC02MzQsMTAgKzYzNCwxOCBAQCB2b2lkIGRvX2NwdV9pbml0KFg4
NkNQVSAqY3B1KQogICAgIENQVVg4NlN0YXRlICplbnYgPSAmY3B1LT5lbnY7CiAgICAgQ1BVWDg2
U3RhdGUgKnNhdmUgPSBnX25ldyhDUFVYODZTdGF0ZSwgMSk7CiAgICAgaW50IHNpcGkgPSBjcy0+
aW50ZXJydXB0X3JlcXVlc3QgJiBDUFVfSU5URVJSVVBUX1NJUEk7CisgICAgdWludDMyX3QgaWNv
dW50X2RlY3IgPSBjcy0+bmVnLmljb3VudF9kZWNyLnUzMjsKKyAgICBpbnQ2NF90IGljb3VudF9l
eHRyYSA9IGNzLT5pY291bnRfZXh0cmE7CiAKICAgICAqc2F2ZSA9ICplbnY7CiAKICAgICBjcHVf
cmVzZXQoY3MpOworICAgIC8qCisgICAgICogY3B1X3Jlc2V0KCkgd2lwZXMgdGhlIGljb3VudCBk
ZWNyZW1lbnRlcjsga2VlcCB0aGUgdW51c2VkIHNsaWNlCisgICAgICogYnVkZ2V0IHNvIGljb3Vu
dCBhY2NvdW50aW5nIGRvZXMgbm90IGNvdW50IGl0IGFzIGV4ZWN1dGVkLgorICAgICAqLworICAg
IGNzLT5uZWcuaWNvdW50X2RlY3IudTMyID0gaWNvdW50X2RlY3I7CisgICAgY3MtPmljb3VudF9l
eHRyYSA9IGljb3VudF9leHRyYTsKICAgICBjcy0+aW50ZXJydXB0X3JlcXVlc3QgPSBzaXBpOwog
ICAgIG1lbWNweSgmZW52LT5zdGFydF9pbml0X3NhdmUsICZzYXZlLT5zdGFydF9pbml0X3NhdmUs
CiAgICAgICAgICAgIG9mZnNldG9mKENQVVg4NlN0YXRlLCBlbmRfaW5pdF9zYXZlKSAtCg==
--00000000000098dfe7066400f145--

