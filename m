Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798879650;
	b=xuAAydIS+zAACC5niWLLky4XG7unB4rHUqNdtv/+JU3LloeGXF2vX9Il+AbmQKiLUQdz
	 gsftxyS5ybFqhpOb0M960mA5z8sl19RmUMeCMKPY+f/gKIojQYtZNQXqa4hZOdkj0oPfL
	 rQiKh0NzRLqjzUvHivIJR1azKy/JY9+2/MBd+/Q+2opgHi4uuJ1BR/rYFBzZ2oagp4gNG
	 QS8ucnnMuOxBHQO7FnK9YBKn6bc352CzF/Il5LYPnwJQidVFlp/Lu3hgnnu7Qbdy7exJX
	 /ltgimpJByvI2I8qtHSrQTrtVF6kowvD7DiOfGapujt4arnJaI3ud9nTBf7jU9MBkdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879650;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u6/Q4NpQH3QeWDn7zbFhbaDGtSCsHSxC2gcQhIJaNMw=;
	b=TIMfLYsbrDI24VqKz0dUcid8z9OJzg81PQ2UXkBvSiQqur0Gd/VHNHYcyfd1dVnJFZO3
	 qLv5A25eA/9aYymjABISE3aqk8hkj87isjPMLvTl0nZqe0n/o4bsrhc9GlaJNV+viybOs
	 3InkrnlYEt4/HS/IrkyGd78FTLNRvcilSi0tKQF+FklfNjGT1B7jFgrktEMSXjxY4HFga
	 njs0Iaw2QdkD4dTNxjycDGzR+SER9TXGyfuP38BjOMnB5wNnVYQ0WzdYer/+AnNiUntP+
	 +6a5J9DHwdmPednVawljpFCFzekur1cIex/LQ+9vXglLmZ9uTDHOQFGTrDWHmT+Wsxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvlaaSbQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B652606A688;
	Sat,  2 Jan 2027 08:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvlaaSbQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798879650;
	b=j7jvnRX4XZ1zRsUNvn9+NMg+/Afla/h+Zm4XIdkBDc8B5MFhEFHIDUu3rthoc+/bcPmK
	 ydr1dr8Jtcj4PMsobBjBkZ+qd3cqb8uzd9D6vBNIodeQO4JAccWObG7QCpMI6VugfQskg
	 fakXr4oIlEXEI1DlG1Ot34vupkMaq4H34EPGD7PWez0EkCEDL/7cUNZugVbbgoCpRTFvM
	 KDgNBc2hJ4gXudO8GqmdRSNSAjVfC2B2GMXE0Gr3rMxjP4fgRD6sNU6LXuEXWeV4qIBPW
	 dP7ezaiEexeOuZv+pV4sGnl6D6aV64vc5uoRw2gm/CobdMOs+hghephyATFvO7ODo6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798879650;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u6/Q4NpQH3QeWDn7zbFhbaDGtSCsHSxC2gcQhIJaNMw=;
	b=f17dFtNpTlEqvOg8xGKPusRKriTYhkcXAVOSFIMJ/sKp9xfpCpQ+sIzvEvz01p10jzq4
	 17pdoS7hAONQk6a3LHK44Qz1D3T4jetLuQw3CLDw2Ufs7ibRHsuKW9R6nLc5ccMXRo/OR
	 LMMa8xKvp/Fz0FBd/G+Jx9WsFNpmTYTj4lnYudecWK2IGPn5i94zge/YK8Td1O0MFdh6C
	 BWtbr16gt/xBz/ACeON7wrSo+Wy6zUIdqqvhaA2YT558aIKsmQ5rb+qvaqcvye2bWuMU/
	 lz5XUteb67rn/eTsJqtC0TnHZ45AR0uDjg4Sygg5nBSGgspDumMsyWAFDJS9p7ZI/Bg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC2381F000D0;
	Sat,  2 Jan 2027 08:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798879650;
	bh=u6/Q4NpQH3QeWDn7zbFhbaDGtSCsHSxC2gcQhIJaNMw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GvlaaSbQR0a3OEdXiOyR0rCYjAtcTTyqn7MGUx6pjxgmHtwMJhOwouBSIXptQXXlG
	 +Nr+J6YFAuTKXkSixT+k/RSCH7x9ClZUsgYEO6u7WyTlojtiav7oyyolyXMMLx6NQA
	 x3MH9lbzgZxWX0ItEj2HXLaBoITw3xI5qdf9zcdqplD8b9U/APHvV2ZZneISw1yxSH
	 596RxWs3hvpOp/Kag3vGDUhWoVhvKUtnmz9O532Oy5PqS3hS664VwQyU9dCxaxWPsx
	 CtYhOCBU84w/zbWzjRgiz185DGbcCPd68kipQcOEIaSYNSrVmu7Zc3ZPb0SDDtXvGw
	 EONbadf8IH2jw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7BB9D594F0;
	Sat,  2 Jan 2027 08:47:29 +0000 (UTC)
From: Emir Faruk Topal via B4 Relay <devnull+topalemirfaruk1.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 11:47:29 +0300
Subject: [PATCH RESEND 1/2] insert-sys-cert: compare certificates with
 memcmp()
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-insert-sys-cert-fixes-v1-1-3b2a340ace84@gmail.com>
References: <20270102-insert-sys-cert-fixes-v1-0-3b2a340ace84@gmail.com>
In-Reply-To: <20270102-insert-sys-cert-fixes-v1-0-3b2a340ace84@gmail.com>
To: jarkko@kernel.org, zohar@linux.ibm.com, dhowells@redhat.com
Cc: linux-kernel@vger.kernel.org, keyrings@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798879648; l=1449;
 i=topalemirfaruk1@gmail.com; s=20270102; h=from:subject:message-id;
 bh=FgRBcflnXTuATG4kcw6zH10EUkg7zgCyqP68qQVH59s=;
 b=BusGBUJLquZm807vV4Nxwt2K5uD490wMmTH0nvDccX3znTzm3z/JGyLIrM/SNcS/IN08IcIR6
 YLm0QchYb19D6fnv7KCxOD8Jeru9l6opwOWHoLh9EDVt4Y/LB1lzlJb
X-Developer-Key: i=topalemirfaruk1@gmail.com; a=ed25519;
 pk=sJyGqxY2+7IhwfepHMbk+wkQRiIqWUk3jbsPfB4XWlc=
X-Endpoint-Received: by B4 Relay for topalemirfaruk1@gmail.com/20270102
 with auth_id=2091
X-Original-From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Reply-To: topalemirfaruk1@gmail.com
Content-Transfer-Encoding: 7bit

From: Emir Faruk Topal <topalemirfaruk1@gmail.com>

insert-sys-cert skips the write when the certificate already stored in
vmlinux has the same size and contents as the new file.  The comparison
uses strncmp(), which stops at the first NUL byte.

X.509 certificates are DER encoded and normally contain NUL bytes.  If a
new certificate has the same size as the stored one and the same bytes
up to the first NUL, strncmp() reports a match even when later bytes
differ.  The tool then prints "Certificate was already inserted.",
exits successfully, and leaves vmlinux unchanged.

Compare the certificate bytes with memcmp() instead.  A certificate
that is actually identical is still reported as already inserted.

Fixes: c4c361059585 ("KEYS: Reserve an extra certificate symbol for inserting without recompiling")
Signed-off-by: Emir Faruk Topal <topalemirfaruk1@gmail.com>
---
 scripts/insert-sys-cert.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/insert-sys-cert.c b/scripts/insert-sys-cert.c
index 8902836c23..46c8b9b8d8 100644
--- a/scripts/insert-sys-cert.c
+++ b/scripts/insert-sys-cert.c
@@ -387,7 +387,7 @@ int main(int argc, char **argv)
 
 	/* If the existing cert is the same, don't overwrite */
 	if (cert_size == *used &&
-	    strncmp(cert_sym.content, cert, cert_size) == 0) {
+	    memcmp(cert_sym.content, cert, cert_size) == 0) {
 		warn("Certificate was already inserted.\n");
 		exit(EXIT_SUCCESS);
 	}

-- 
2.47.3


