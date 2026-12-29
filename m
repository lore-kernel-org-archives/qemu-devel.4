Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDAE606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=q15RV/G+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=Cv7i8ZfF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=jkzzmNjNYKIRJwIPCEovFjEtV78yOciizhcb74Ds6Y0=; b=q15RV/G+0egMJVO0m5ublk
	nMWSrF38MsvvdGDAkjcLoBAZELH4D53ksbtcLPebzMe1g+55xwh2GtUv6ePUOv0CQN+slU1ys+mix
	ebbBsEH0/YjAKQFWH+Pd8PzUxd1OEVlUGEV95BEPVa5W9g4db7fan3uXFR5y9Y/VSO8eSc6vNpBUU
	XaTkrIP4I1BaWhj/rYg2x9lJfRJiFWez3BhJzcRvGLKlf65eWgivvgw42DUoLtF/TBk7QQyh58YmZ
	PqBr7/xZDvfqpEeyi+CIISD5/0nn5ny5M4nTm/tdlrV7N/fUigXV8eyNM3AA5agzpg6+QiW9rDggS
	Ac9SUSufmadw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibyj-0003aC-Qp; Tue, 29 Dec 2026 13:31:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvT-0004jh-9U
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:04 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvK-0002ZN-Eu
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=jkzzmNjNYKIRJwIPCEovFjEtV78yOciizhcb74Ds6Y0=; b=Cv7i8ZfF/cpRBVI
 d9rjfeFV8CI5CQJPW8rS0tld7yeOCYWhFXP+HrHM6IW5AX2j1G+PlU8tEpW+u09BAgw5IRG/VVwZ0
 LWYs7ctcPgrFx44QXtiQ2XehQjmweBKFptkdFfZCxTcv34Fw7kTn8x83sZpe4yIxB63bjrEpJKqyp
 bE=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 31/56] helper-to-tcg: TcgGenPass, introduce StringBuilder
Date: Tue, 29 Dec 2026 19:32:46 +0100
Message-ID: <20261229183312.27880-32-anjo@rev.ng>
In-Reply-To: <20261229183312.27880-1-anjo@rev.ng>
References: <20261229183312.27880-1-anjo@rev.ng>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=94.130.142.21; envelope-from=anjo@rev.ng;
 helo=rev.ng
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
Reply-to:  Anton Johansson <anjo@rev.ng>
From:  Anton Johansson via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Owning string allocator to be used in the backend for bulk string
lifetime management and ownership.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 .../src/TcgGenPass/StringBuilder.hpp          | 79 +++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/StringBuilder.hpp

diff --git a/subprojects/helper-to-tcg/src/TcgGenPass/StringBuilder.hpp b/subprojects/helper-to-tcg/src/TcgGenPass/StringBuilder.hpp
new file mode 100644
index 0000000000..cc44e73cc1
--- /dev/null
+++ b/subprojects/helper-to-tcg/src/TcgGenPass/StringBuilder.hpp
@@ -0,0 +1,79 @@
+//
+//  Copyright(c) 2026 rev.ng Labs Srl. All Rights Reserved.
+//
+//  This program is free software; you can redistribute it and/or modify
+//  it under the terms of the GNU General Public License as published by
+//  the Free Software Foundation; either version 2 of the License, or
+//  (at your option) any later version.
+//
+//  This program is distributed in the hope that it will be useful,
+//  but WITHOUT ANY WARRANTY; without even the implied warranty of
+//  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+//  GNU General Public License for more details.
+//
+//  You should have received a copy of the GNU General Public License
+//  along with this program; if not, see <http://www.gnu.org/licenses/>.
+//
+
+#pragma once
+
+#include <llvm/ADT/SmallString.h>
+#include <llvm/ADT/StringRef.h>
+#include <llvm/ADT/Twine.h>
+#include <llvm/Support/Allocator.h>
+#include <llvm/Support/FormatVariadic.h>
+#include <llvm/Support/StringSaver.h>
+#include <llvm/Support/raw_ostream.h>
+
+#include <initializer_list>
+#include <string.h> // for memcpy
+
+//
+// StringBuilder
+//
+// Provides bulk creation, storage, and lifetime management of strings.
+//
+class StringBuilder {
+    llvm::BumpPtrAllocator Alloc;
+    llvm::StringSaver Saver{Alloc};
+
+  public:
+    StringBuilder() = default;
+    StringBuilder(const StringBuilder &) = delete;
+    StringBuilder &operator=(const StringBuilder &) = delete;
+
+    llvm::StringRef save(llvm::StringRef S) { return Saver.save(S); }
+    llvm::StringRef save(const llvm::Twine &T) { return Saver.save(T); }
+
+    template <typename... Ts>
+    llvm::StringRef format(const char *Fmt, Ts &&...Vals) {
+        return save(llvm::formatv<Ts...>(Fmt, std::forward<Ts>(Vals)...));
+    }
+
+    void reset() { Alloc.Reset(); }
+};
+
+//
+// Stream wrapper around a StringBuilder, allowing easy formatting and saving of
+// strings through
+//
+//   StringRef Str = (StringStream(SB) << "uint" << Size << "_t").ref();
+//
+class StringStream : public llvm::raw_ostream {
+    StringBuilder &SB;
+    llvm::SmallString<128> Buf;
+
+    void write_impl(const char *P, size_t N) override { Buf.append(P, P + N); }
+    uint64_t current_pos() const override { return Buf.size(); }
+
+  public:
+    explicit StringStream(StringBuilder &SB)
+        : raw_ostream(/*unbuffered=*/true), SB(SB) {}
+
+    template <typename T> StringStream &operator<<(T &&V) {
+        static_cast<llvm::raw_ostream &>(*this) << std::forward<T>(V);
+        return *this;
+    }
+
+    llvm::StringRef ref() { return SB.save(Buf.str()); }
+};
-- 
2.52.0


