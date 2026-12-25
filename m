Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C478F606A334
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 05:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tfPRwimb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgy6f-0004BD-8J; Fri, 25 Dec 2026 00:44:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arisetty@gmail.com>)
 id 1xgy6Y-00049l-H0
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 00:44:40 -0500
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arisetty@gmail.com>)
 id 1xgy6W-0004s1-IX
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 00:44:38 -0500
Received: by mail-dl1-x122a.google.com with SMTP id
 a92af1059eb24-1bd2ee5cfbdso3116002c88.0
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 21:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798177475; x=1798782275; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9KJaM2EtEpCDZznqbEXWW3Xeui52Hak4HAF8xq4VuaM=;
 b=tfPRwimbRKzXdFQEUgRDOGZTye2ExVbWsEt9oEwIStBi8rh0O8JGuZSQT4qaQZ1WwN
 KTRQKnaToYQoxPt9WqmXRN1/YTn3spoOh6PZTh5p4G2ruhs8uJ8JjrUmRalJmqlGnTsD
 69+PVcGlVipm8/8dxnrB+jhWVD55XD0y/ZRs49s7V+5cQnY454BxQMWFoL92nh2rdZEi
 grc86eeetDoSDoKAgxEHKrBSFbZKeViP0qPMWodQLyaLS3mLGCYYCJF8JxIfcEocpL6p
 mJE1dYEVui/b2QUV2zKfJL0DIOvdlzecrp2MfO+zXL+uaJBrtYaGhPolxtLvHr9DEGSo
 18oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798177475; x=1798782275;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9KJaM2EtEpCDZznqbEXWW3Xeui52Hak4HAF8xq4VuaM=;
 b=QprgFSRrGl5GAHLF0Z7F4F5gAaBfnrffc3fBfJBbEx649CrJBbbEDsEcUrMwCUfWU8
 QsyDVbt1vuwpEYINiPVNseEeTYubCCeyaDAm+YKYBbJLRtQDTw5ZB6mpONjsbC436VTi
 j1+bYmfVJ88DeUO17BYm/MaKFJytx1052vpHW1I6oN1+mWo/j4rhmnRwm7CKSKoDPv/y
 WD8I9Rzfq90KOGL+ujSlHQhhJ6kKPUoDvvtCl9ljmZBLLetowitucw9Atk2VxzaF2mJs
 eJVXP34xQ+M+QBUJ8EAnw+A5eD/88MynQ3wjxJhJi0jCrbyAvXfqc8CdAeP0TLVwYdO0
 ocJQ==
X-Gm-Message-State: AB4q+uHMnDFRf14mMZ0WtLjsxYXwO/u7WJsHbQrJdmTWdLvnD+uf3otK
 op5jWUdZw5/IyL2dY09G/KMt3CyjF1cRBE2UNi10lDBdPZEfKcamTo66W4bMzw==
X-Gm-Gg: AZFdTZdcbj0VamLyqTPSC0LXKYk3nD3GEv/SSp5EHY7qnDMgy0o87Qn36Y3GLUtI0ON
 jpsTKoYfl8QAckqNOZOILhTgIReBP3gqMDqp7zfceWddihgRJQgu/589hFn954zTguw3IRGqCnX
 ph+SosC/Bt773pIUp1Iam3+fyYbTILmlf2Vs0z0ZKcSK6UUUEEQkJiHsqQGUySfRYg+60k3CQZx
 +yEsP1dxDMxMQ6tSJwr3FUunsnn9panRGxm10jm6BSQVALfxl7yxYNSDywWcc43VE43juT6eEBE
 EcsxOIDUeuOdy05gWOgzP/N3ScvWp7cwsv/Ym9BkR17lK0ewdodzEkOiBemQ2Kqm88cXkBf32lP
 UXyOxT3Vx3gfp7HsHD5MNBMbi51dAsLHwLaSo8gh5vnvC4Ve9XsavCzuDMUJJmv3Qe50kn7Od/9
 rsUJaLuLikRixP1Q5YCT59W5UlP+Tn9l2xSVnAvI9y1zxdBvXoY2QShJyJF2KfhEhPNhNj36yT+
 7L+HhRsIsgrFdk89S0/wazcQF63eWpyaF+CEUt1M/eH3kB0+Ll5W/PAjogc73nLVUo+xQxHym2S
 LUUvhDeI8fc6JD2KN2o6CXNwDoixqpaNI5CzdpG+duGDQ3uDzIVTLiRdjLcCIOmwGN/qc9VQmFU
 T5d0wDHaw1dQ56OvV9gGxcWNu57nZvYSLsOuB
X-Received: by 2002:a05:701b:221a:b0:1c5:d0d1:4e0e with SMTP id
 a92af1059eb24-1c9b96d1e74mr9240664c88.32.1798177474726; 
 Thu, 24 Dec 2026 21:44:34 -0800 (PST)
Received: from sjc-mpif4.attlocal.net
 ([2600:1700:38c1:3ae0:a032:f7a4:19f9:4da7])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c160d18635sm53733663c88.15.2026.12.24.21.44.34
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 24 Dec 2026 21:44:34 -0800 (PST)
From: Chakravarthy Arisetty <arisetty@gmail.com>
X-Google-Original-From: Chakravarthy Arisetty <carisett@akamai.com>
To: qemu-devel@nongnu.org
Cc: stefanb@linux.vnet.ibm.com, armbru@redhat.com, eblake@redhat.com,
 Chakravarthy Arisetty <carisett@akamai.com>
Subject: [PATCH v2 2/2] tpm-emulator: Track peer liveness and in-flight
 command duration
Date: Thu, 24 Dec 2026 21:44:23 -0800
Message-ID: <20261225054423.7316-3-carisett@akamai.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225054423.7316-1-carisett@akamai.com>
References: <20261225054423.7316-1-carisett@akamai.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122a;
 envelope-from=arisetty@gmail.com; helo=mail-dl1-x122a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement TPMBackendClass->get_health() for the tpm-emulator backend:

- Retrieve the peer emulator PID via SO_PEERCRED on the control socket
  (when available) and check liveness on demand with kill(pid, 0).
- Record cmd_in_flight and cmd_start_ns around request execution to
  report how long the current TPM command has been running in
  milliseconds.

Protect this state with a dedicated leaf mutex (health_lock) so
query-tpm-health can run safely out-of-band without contending with
tpm_emu->mutex or the BQL.

AI-used-for: code
Signed-off-by: Chakravarthy Arisetty <carisett@akamai.com>
---
 backends/tpm/tpm_emulator.c | 65 +++++++++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/backends/tpm/tpm_emulator.c b/backends/tpm/tpm_emulator.c
index 0c9e32f36a..ea0cd738ad 100644
--- a/backends/tpm/tpm_emulator.c
+++ b/backends/tpm/tpm_emulator.c
@@ -45,6 +45,10 @@
 #include "chardev/char-fe.h"
 #include "trace.h"
 #include "qom/object.h"
+#include <signal.h>
+#include <sys/socket.h>
+#include "io/channel-socket.h"
+#include "chardev/char-socket.h"
 
 #define TYPE_TPM_EMULATOR "tpm-emulator"
 OBJECT_DECLARE_SIMPLE_TYPE(TPMEmulator, TPM_EMULATOR)
@@ -85,6 +89,13 @@ struct TPMEmulator {
 
     bool relock_storage;
     VMChangeStateEntry *vmstate;
+
+    /* Peer liveness & in-flight command tracking */
+    pid_t peer_pid;
+    bool has_peer_pid;
+    bool cmd_in_flight;
+    int64_t cmd_start_ns;
+    QemuMutex health_lock;
 };
 
 struct tpm_error {
@@ -271,6 +282,11 @@ static void tpm_emulator_handle_request(TPMBackend *tb, TPMBackendCmd *cmd,
 
     trace_tpm_emulator_handle_request();
 
+    qemu_mutex_lock(&tpm_emu->health_lock);
+    tpm_emu->cmd_in_flight = true;
+    tpm_emu->cmd_start_ns = qemu_clock_get_ns(QEMU_CLOCK_REALTIME);
+    qemu_mutex_unlock(&tpm_emu->health_lock);
+
     if (tpm_emulator_set_locality(tpm_emu, cmd->locty, errp) < 0 ||
         tpm_emulator_unix_tx_bufs(tpm_emu, cmd->in, cmd->in_len,
                                   cmd->out, cmd->out_len,
@@ -278,6 +294,10 @@ static void tpm_emulator_handle_request(TPMBackend *tb, TPMBackendCmd *cmd,
         tpm_util_write_fatal_error_response(cmd->out, cmd->out_len,
                                             TPM_EMULATOR(tb)->tpm_version);
     }
+
+    qemu_mutex_lock(&tpm_emu->health_lock);
+    tpm_emu->cmd_in_flight = false;
+    qemu_mutex_unlock(&tpm_emu->health_lock);
 }
 
 static int tpm_emulator_probe_caps(TPMEmulator *tpm_emu)
@@ -616,6 +636,27 @@ static int tpm_emulator_block_migration(TPMEmulator *tpm_emu)
     return 0;
 }
 
+static void tpm_emulator_update_peer_pid(TPMEmulator *tpm_emu)
+{
+#ifdef SO_PEERCRED
+    Chardev *chr = qemu_chr_fe_get_driver(&tpm_emu->ctrl_chr);
+    if (chr && object_dynamic_cast(OBJECT(chr), TYPE_CHARDEV_SOCKET)) {
+        SocketChardev *s = SOCKET_CHARDEV(chr);
+        QIOChannelSocket *sioc = QIO_CHANNEL_SOCKET(s->ioc);
+        struct ucred cred;
+        socklen_t len = sizeof(cred);
+
+        if (sioc && getsockopt(sioc->fd, SOL_SOCKET, SO_PEERCRED,
+                               &cred, &len) == 0 && cred.pid > 0) {
+            qemu_mutex_lock(&tpm_emu->health_lock);
+            tpm_emu->peer_pid = cred.pid;
+            tpm_emu->has_peer_pid = true;
+            qemu_mutex_unlock(&tpm_emu->health_lock);
+        }
+    }
+#endif
+}
+
 static int tpm_emulator_prepare_data_fd(TPMEmulator *tpm_emu)
 {
     ptm_res res;
@@ -642,6 +683,8 @@ static int tpm_emulator_prepare_data_fd(TPMEmulator *tpm_emu)
         goto err_exit;
     }
 
+    tpm_emulator_update_peer_pid(tpm_emu);
+
     close(fds[1]);
 
     return 0;
@@ -1039,6 +1082,7 @@ static void tpm_emulator_inst_init(Object *obj)
     tpm_emu->options = g_new0(TPMEmulatorOptions, 1);
     tpm_emu->cur_locty_number = ~0;
     qemu_mutex_init(&tpm_emu->mutex);
+    qemu_mutex_init(&tpm_emu->health_lock);
     tpm_emu->vmstate =
         qemu_add_vm_change_state_handler(tpm_emulator_vm_state_change,
                                          tpm_emu);
@@ -1086,12 +1130,31 @@ static void tpm_emulator_inst_finalize(Object *obj)
     tpm_sized_buffer_reset(&state_blobs->permanent);
     tpm_sized_buffer_reset(&state_blobs->savestate);
 
+    qemu_mutex_destroy(&tpm_emu->health_lock);
     qemu_mutex_destroy(&tpm_emu->mutex);
     qemu_del_vm_change_state_handler(tpm_emu->vmstate);
 
     vmstate_unregister(NULL, &vmstate_tpm_emulator, obj);
 }
 
+static void tpm_emulator_get_health(TPMBackend *tb, TPMHealthInfo *info)
+{
+    TPMEmulator *tpm_emu = TPM_EMULATOR(tb);
+
+    qemu_mutex_lock(&tpm_emu->health_lock);
+    if (tpm_emu->has_peer_pid) {
+        info->has_alive = true;
+        info->alive = (kill(tpm_emu->peer_pid, 0) == 0 || errno == EPERM);
+    }
+    if (tpm_emu->cmd_in_flight) {
+        int64_t elapsed_ns =
+            qemu_clock_get_ns(QEMU_CLOCK_REALTIME) - tpm_emu->cmd_start_ns;
+        info->has_in_flight_ms = true;
+        info->in_flight_ms = elapsed_ns / 1000000;
+    }
+    qemu_mutex_unlock(&tpm_emu->health_lock);
+}
+
 static void tpm_emulator_class_init(ObjectClass *klass, const void *data)
 {
     TPMBackendClass *tbc = TPM_BACKEND_CLASS(klass);
@@ -1109,6 +1172,8 @@ static void tpm_emulator_class_init(ObjectClass *klass, const void *data)
     tbc->get_tpm_options = tpm_emulator_get_tpm_options;
 
     tbc->handle_request = tpm_emulator_handle_request;
+
+    tbc->get_health = tpm_emulator_get_health;
 }
 
 static const TypeInfo tpm_emulator_info = {
-- 
2.50.1 (Apple Git-155)


